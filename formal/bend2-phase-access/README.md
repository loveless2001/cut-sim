# Reconstructing eight phases from readout contexts

What can a detector learn about a preparation when a controller can append the
same operation to either candidate? This finite model implements the gate menu
from [Operational Structural Reconstruction](../../docs/operational-structural-reconstruction.md).
It can reproduce every distinction between phase labels with rational weights.
Matching the ideal probabilities asks more of the model.

## Procedures and assumptions

Prepare $|0\rangle$, apply $H$ and then a word of $T$ gates. The resulting
preparation has label $k$ modulo eight. A context appends $m$ further $T$ gates
and chooses its readout. The detector receives only a bit. The controller knows
the context and compares bit laws at fixed settings. Giving the detector the
preparation label would settle a different question.

In the ticket model a phase step advances a symbolic label. With the analyzer
present, the zero weights are $(8,7,4,1,0,1,4,7)$ out of eight. In the algebraic
model $H,T$ act in $\mathbb Q(i,\sqrt2)$ and the analyzer is a final coherent
$H$. Both models assign probability $1/2$ to zero with basis readout alone.
These rules specify one terminal binary measurement per run. They assume fresh
preparations and a common phase reference where the final $H$ is used.

## What the checker establishes

| Admissible contexts | Classes of preparations in both models | Witness |
|---|---|---|
| Any finite $T$ suffix and basis readout | One | Every zero probability is $1/2$. |
| Final $H$ and no suffix | Five | The equal pairs are $(1,7),(2,6),(3,5)$. Labels 0 and 4 each stand alone. |
| Final $H$ with a choice of suffix | Eight | For label $k$, the unique suffix $m$ in 0 through 7 that gives $p(0)=1$ satisfies $k+m=0\pmod 8$. |

For example, labels 1 and 7 give the same immediate analyzer law. Appending one
$T$ changes them to labels 2 and 0, with zero probabilities $1/2$ and $1$.
Thus equality for a single analyzer fails substitution into a longer context.
The distinct signatures in the last row describe ideal distributions. A single
recorded zero does not identify a preparation.

[PROOF.bend](PROOF.bend) checks concatenation for arbitrary finite words by
induction, the eight-step identity, and restricted equivalence for any suffix.
For expanded access it computes the eight signatures, the one-step witness and
the different HTH weights. Each signature packs eight predicates $p(0)=1$
into a natural number with suffix zero in the least significant bit.

## Comparing weights with standard QM

Let $z=e^{i\pi/4}$. Multiplying the ideal gates gives zero amplitude
$(1+z^k)/2$ with the analyzer, hence $p_k=(1+\cos(k\pi/4))/2$.
The gate entries and their conjugates lie in the algebraic field above. Its
embedding into the complex numbers preserves every product and sum in the
Born calculation, so the standard-QM and algebraic predictions coincide here.

[Model.bend](Model.bend) names each binary law by the sign of $c_k=2p_k-1$ and
the natural number $16c_k^2$, with positive sign at zero. These two fields
determine $p_k$ uniquely on this menu. At $k=1$ both signs are positive.
The ticket strength is 9 and the Born strength is 8, giving $7/8$ and
$(2+\sqrt2)/4$, respectively.

A quarter turn tests a relation between settings. Bend checks that the algebraic
strengths at $k$ and $k+2$ sum to 16 at every phase. For the ticket model the
sum is 18 at phases 1 and 3. If **equal squared biases** at 1 and 3 and the
**unit quadrature sum** are both required, then $2c_1^2=1$. Rational weights
would give rational $c_1$, whereas the solutions are $\pm1/\sqrt2$.
This last inference uses elementary arithmetic outside Bend. The analyzer and
the exact readout constraints are physical inputs. The cycle structure by itself
does not select a number field or require a continuum.

## Verification

Run from this directory with Bend 2.0.40 and Python 3.

```sh
bend PROOF.bend --verdict
python3 check_readouts.py --bend "$(command -v bend)"
```

The second command calculates the ticket weights as fractions and the Born
contrasts using $z^4=-1$ and $z-z^3=\sqrt2$. It asks the Bend kernel to check
all 32 encoded predictions against those independent values. Neither command
samples a detector. Agreement covers the declared preparation and readout
family. Extending the proof to arbitrary words with intermediate $H$ gates,
adaptive measurements or Palmer's own admissibility rules requires additional
model definitions.
