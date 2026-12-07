import Base

# Starting immediately after the first H, a word of T gates advances a phase.
type Phase is Data:
  Phase0{}
  Phase1{}
  Phase2{}
  Phase3{}
  Phase4{}
  Phase5{}
  Phase6{}
  Phase7{}

def step(p: Phase) -> Phase:
  match p:
    case Phase0{}: Phase1{}
    case Phase1{}: Phase2{}
    case Phase2{}: Phase3{}
    case Phase3{}: Phase4{}
    case Phase4{}: Phase5{}
    case Phase5{}: Phase6{}
    case Phase6{}: Phase7{}
    case Phase7{}: Phase0{}

def advance(n: Nat, p: Phase) -> Phase:
  match n:
    case 0n: p
    case 1n+rest: advance(rest, step(p))

type Prediction is Data:
  EightTickets{}
  Algebraic{}

type Analyzer is Data:
  BasisOnly{}
  FinalHadamard{}

# A binary law encoded as sign and 16 * (2 * Pr(0) - 1)^2.
# At zero contrast use True as the canonical sign.
type Contrast is Data:
  Contrast{nonnegative: Bool, squared_scaled: Nat}

def odd_strength(model: Prediction) -> Nat:
  match model:
    case EightTickets{}: 9n
    case Algebraic{}: 8n

def interference(model: Prediction, p: Phase) -> Contrast:
  match p:
    case Phase0{}: Contrast{True{}, 16n}
    case Phase1{}: Contrast{True{}, odd_strength(model)}
    case Phase2{}: Contrast{True{}, 0n}
    case Phase3{}: Contrast{False{}, odd_strength(model)}
    case Phase4{}: Contrast{False{}, 16n}
    case Phase5{}: Contrast{False{}, odd_strength(model)}
    case Phase6{}: Contrast{True{}, 0n}
    case Phase7{}: Contrast{True{}, odd_strength(model)}

def readout(analyzer: Analyzer, model: Prediction, p: Phase) -> Contrast:
  match analyzer:
    case BasisOnly{}: Contrast{True{}, 0n}
    case FinalHadamard{}: interference(model, p)

def strength(c: Contrast) -> Nat:
  match c:
    case Contrast{nonnegative, squared_scaled}: squared_scaled

# T twice shifts the analyzer setting by a quarter turn.
def quadrature_sum(+model: Prediction, +p: Phase) -> Nat:
  Nat.add(strength(interference(model, p)),
          strength(interference(model, advance(2n, p))))

# A bit in the signature indicates that this context predicts outcome 0
# with certainty. Encode the contexts with 0 through 7 extra T gates, in order.
def certain_zero(law_value: Contrast) -> Nat:
  match law_value:
    case Contrast{nonnegative, squared_scaled}:
      match nonnegative:
        case False{}: 0n
        case True{}:
          match squared_scaled:
            case 16n: 1n
            case _: 0n

def signature(n: Nat, +model: Prediction, +p: Phase) -> Nat:
  match n:
    case 0n: 0n
    case 1n+rest:
      Nat.add(certain_zero(readout(FinalHadamard{}, model, p)),
              Nat.mul(2n, signature(rest, model, step(p))))

def signatures(+model: Prediction) -> List<Nat>:
  [signature(8n, model, Phase0{}),
   signature(8n, model, Phase1{}),
   signature(8n, model, Phase2{}),
   signature(8n, model, Phase3{}),
   signature(8n, model, Phase4{}),
   signature(8n, model, Phase5{}),
   signature(8n, model, Phase6{}),
   signature(8n, model, Phase7{})]
