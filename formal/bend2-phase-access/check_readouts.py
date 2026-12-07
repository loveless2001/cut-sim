"""Compare Bend's complete readout tables with exact ticket and Born probabilities."""

import argparse
from fractions import Fraction
from pathlib import Path
import shutil
import subprocess
import tempfile


def born_contrast(k):
    # After the final H, the zero amplitude is (1 + z**k)/2, z = exp(i*pi/4).
    # Thus 2 * (2*p - 1) = z**k + z**(-k). Reduce using z**4 = -1.
    coefficients = [0] * 4
    for exponent in (k % 8, -k % 8):
        coefficients[exponent % 4] += 1 if exponent < 4 else -1
    a, b, c, d = coefficients
    # z - z**3 = sqrt(2), hence the real result is a + b*sqrt(2).
    if c != 0 or d != -b or a * b != 0:
        raise ValueError(f"unexpected coefficients at phase {k}: {coefficients}")
    return a + b >= 0, 4 * (a * a + 2 * b * b)


def ticket_contrast(tickets):
    bias = 2 * Fraction(tickets, 8) - 1
    strength = 16 * bias**2
    if strength.denominator != 1:
        raise ValueError("the ticket probability falls outside the declared encoding")
    return bias >= 0, strength.numerator


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bend", default="bend", help="Bend executable")
    args = parser.parse_args()
    checks = ["import Base", "import ./Model.bend as M", ""]
    for k, tickets in enumerate((8, 7, 4, 1, 0, 1, 4, 7)):
        for model, expanded in (("EightTickets", ticket_contrast(tickets)),
                                ("Algebraic", born_contrast(k))):
            # The restricted Born probability is |z**k|^2 / 2 = 1/2.
            for analyzer, (sign, strength) in (("BasisOnly", (True, 0)),
                                               ("FinalHadamard", expanded)):
                checks.extend([
                    f"def check_{model}_{analyzer}_{k}() ->",
                    f"  {{M.readout(M.{analyzer}{{}}, M.{model}{{}}, M.Phase{k}{{}}) ==",
                    f"   M.Contrast{{{sign}{{}}, {strength}n}} : M.Contrast}}:",
                    "  {==}",
                    "",
                ])
    with tempfile.TemporaryDirectory() as directory:
        root = Path(directory)
        shutil.copyfile(Path(__file__).with_name("Model.bend"), root / "Model.bend")
        (root / "Readouts.bend").write_text("\n".join(checks), encoding="utf-8")
        subprocess.run([args.bend, "Readouts.bend", "--verdict"], cwd=root, check=True)
    print("Verified 32 binary laws (two models, two readouts, eight phases).")


if __name__ == "__main__":
    main()
