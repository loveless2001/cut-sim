import Base
import ./Model.bend as M

# Joining two finite T words agrees with applying them in sequence.
def compose_words(a: Nat, +b: Nat, p: M.Phase) ->
  {M.advance(Nat.add(a,b),p) == M.advance(b,M.advance(a,p)) : M.Phase}:
  match a:
    case 0n: {==}
    case 1n+rest: compose_words(rest, b, M.step(p))

def eight_steps(p: M.Phase) -> {M.advance(8n,p) == p : M.Phase}:
  match p:
    case M.Phase0{}: {==}
    case M.Phase1{}: {==}
    case M.Phase2{}: {==}
    case M.Phase3{}: {==}
    case M.Phase4{}: {==}
    case M.Phase5{}: {==}
    case M.Phase6{}: {==}
    case M.Phase7{}: {==}

# Even arbitrary finite T suffixes leave all restricted binary laws equal.
def restricted_equivalence(+model: M.Prediction, +n: Nat, a: M.Phase, b: M.Phase) ->
  {M.readout(M.BasisOnly{},model,M.advance(n,a)) ==
   M.readout(M.BasisOnly{},model,M.advance(n,b)) : M.Contrast}:
  {==}

# With the analyzer alone, the opposite phase labels 1 and 7 still agree.
def reflected_phases(+model: M.Prediction) ->
  {M.readout(M.FinalHadamard{},model,M.Phase1{}) ==
   M.readout(M.FinalHadamard{},model,M.Phase7{}) : M.Contrast}:
  {==}

# Inserting one common T before that analyzer gives different bit laws.
def after_one_step(+model: M.Prediction) ->
  {[M.interference(model,M.step(M.Phase1{})), M.interference(model,M.step(M.Phase7{}))] ==
   [M.Contrast{True{},0n}, M.Contrast{True{},16n}] : List<M.Contrast>}:
  {==}

# Distinct signature codes witness separation of every pair by an allowed suffix.
def expanded_signatures(model: M.Prediction) ->
  {M.signatures(model) == [1n,128n,64n,32n,16n,8n,4n,2n] : List<Nat>}:
  match model:
    case M.EightTickets{}: {==}
    case M.Algebraic{}: {==}

def hth_weights() ->
  {[M.interference(M.EightTickets{},M.Phase1{}), M.interference(M.Algebraic{},M.Phase1{})] ==
   [M.Contrast{True{},9n}, M.Contrast{True{},8n}] : List<M.Contrast>}:
  {==}

# The Born readout satisfies 16*(cos(theta)^2 + sin(theta)^2) = 16.
def algebraic_quadratures(p: M.Phase) ->
  {M.quadrature_sum(M.Algebraic{}, p) == 16n : Nat}:
  match p:
    case M.Phase0{}: {==}
    case M.Phase1{}: {==}
    case M.Phase2{}: {==}
    case M.Phase3{}: {==}
    case M.Phase4{}: {==}
    case M.Phase5{}: {==}
    case M.Phase6{}: {==}
    case M.Phase7{}: {==}

def ticket_quadrature_witness() ->
  {M.quadrature_sum(M.EightTickets{}, M.Phase1{}) == 18n : Nat}:
  {==}
