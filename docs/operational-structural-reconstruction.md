# Operational Structural Reconstruction

**Research question.** Which features of a numerical description can an observer recover by preparing, composing and comparing procedures? This companion takes the assumptions and inference rules of the [operational core v0.5](operational-core.md) as given. The graph and circuit below admit exact calculations. The lattice examples report existing simulations. The final experiment is a proposal.

## Assumptions and construction

1. **Pre-numeric distinction.** Begin with two record labels, such as “left detector fired” and “right detector fired”. A reader can tell them apart and retain the labels for comparison (OC-A1–A2). Interchanging their names consistently leaves the experiment intact. At this stage the labels carry neither magnitude nor distance.
2. **Composition.** Give each operation an input and output type. A preparation can feed a compatible control and then a readout (OC-A3). A *context* is a permitted procedure with a slot for an operation of a given type. Its specification includes the preparation, reference, earlier records, permitted feedback and final readout. Admissibility also fixes the resource budget. OC-A4 supplies the regularity needed to compare repetitions.
3. **Contextual equivalence.** Fix a realization and an observer's family of admissible contexts $\mathcal C$. For same-type operations $a,b$, write $a\sim_{\mathcal C}b$ when, for every $C\in\mathcal C$, the complete accessible transcripts of $C[a]$ and $C[b]$ have the same law. This uses the probabilistic representation of OC-R1 and applies OC-R3 to substitution in a slot. Equality of transcript laws is an equivalence relation. Substitution through a further operation $D$ is justified when every resulting context $C[D[\cdot]]$ used in the comparison still belongs to the original family. A depth limit or a missing reference can break that closure.
4. **Invariants.** A property descends to the equivalence classes precisely when it has the same value on equivalent operations. For $\mathcal C_0\subseteq\mathcal C_1$, agreement in every larger-family context implies agreement in every smaller-family context, by restriction. Enlarging access can therefore split a class. A change of coordinates for the same apparatus preserves its predictions (OC-R2).
5. **Numerical representation.** Assign numbers or matrices to encode chosen relations. Counts need identifiable repetitions, ratios need a comparison standard, and probabilities need a sampling model. A representation of composition must respect the permitted substitutions. To call it faithful on a scope, show that its distinctions coincide with distinctions in that scope. A model builder can compute more quantities than an observer can read.
6. **Completion.** Specify which approximations count as close and which limits to include. For example, rational numbers completed in the usual absolute-value metric give the reals. Adjoining a root of $x^2-2$ already gives an exact representation of $\sqrt{2}$ in $\mathbb Q(\sqrt{2})$, without taking that completion. An operational choice of distance could instead compare transcript laws by their maximum total-variation distance over a finite menu of contexts. Justifying the choice and the physical meaning of its limits is further work.

### Foundational debts

The construction presupposes recognizable records, repeatable procedure types, compatibility and local sequencing. It also needs a rule for which contexts the apparatus can implement. Distinction alone supplies none of the counting rule, inner product, Born rule, topology or error model used below. Finite trials require an explicit tolerance and budget. Pairwise agreement within a tolerance can fail transitivity, so replacing exact equality with a threshold does not in general produce a quotient.

## Exact results under stated assumptions

**Three-vertex path.** Take the undirected, unweighted path with edges $u{-}v$ and $v{-}w$. Choose the adjacency operator, with entry one for an edge and zero otherwise. In path order,

$$
A=\begin{pmatrix}0&1&0\\1&0&1\\0&1&0\end{pmatrix},
\qquad \det(\lambda I-A)=\lambda(\lambda^2-1)-\lambda
=\lambda(\lambda^2-2).
$$

The eigenvalues are $0,+\sqrt{2},-\sqrt{2}$. Vertex relabelling conjugates $A$ by a permutation matrix and preserves this spectrum. Thus a finite relation has an integer matrix description and irrational algebraic spectral invariants. Access to a graph spectrum would require an apparatus coupling the adjacency operator to a readout. Relabelling invariance by itself supplies no such measurement.

**Single-qubit interference.** Prepare $|0\rangle$, apply Hadamard $H$, then $T=\operatorname{diag}(1,e^{i\pi/4})$, then $H$, and measure in the computational basis. Assume ideal coherent controls, a shared phase convention and the Born rule. The amplitude and probability for zero are

$$
\langle 0|HTH|0\rangle=\frac{1+e^{i\pi/4}}{2},
\qquad p(0)=\frac{2+2\cos(\pi/4)}{4}=\frac{2+\sqrt{2}}{4}.
$$

This exact irrational probability is a prediction of the specified standard-QM circuit. Each recorded shot yields a bit and each finite relative frequency is rational. Palmer's invariant-set proposal puts constraints on physically admissible states and phases. A test of that proposal would need its own account of the implemented controls, their precision and the resulting record probabilities. The ideal calculation alone gives no refutation of Palmer. [Palmer, *A Gravitational Theory of the Quantum*](https://arxiv.org/abs/1709.00329)

## Existing numerical results and their scope

| Procedure | Recorded evidence | Scope of inference |
|---|---|---|
| Endogenous lattice ruler | The impurity bound-state widths approach $\mathrm{rod}_x/\mathrm{rod}_y=\sqrt{J_x/J_y}$ in the large-rod regime. At $J_x/J_y=2$ the reported width ratio is 1.4142, the front-speed ratio in rods per tick is 1.4195, and the long-wavelength packet ratio is 1.0002. | The rod absorbs part of the anisotropy. The fastest front still reveals the axis. The general cancellation claim failed, while the corrected claim has support for the tested infrared observables. [Ruler results](results-writeup.md) |
| Same orientation comparison on side R, two readouts | With the mirror preparation at $N=128$, $\beta=1$, half a tick, the resolved normal-correlation block has fitted exponent 1.999718 in weak coupling $g$. Joint readout with a local pair reference gives 0.999935. | The normal block is even in $g$. A phase reference shared with the preparation exposes an odd pair amplitude. Both channels retain the sampled zero-coupling null. These are fits on the declared grid with channel-specific resolution limits. [Follow-up and fit windows](results-writeup-followup.md) |

The original battery also found an approximately linear response when comparing mirror and scrambled purifications. That comparison varies the purification. The pair-reference example above holds the orientation question fixed and varies the apparatus. The original zero-coupling verdicts use their preregistered side-R scope. [Original orientation results](results-writeup-orientation.md)

## Proposed experiment under expanded access

Use fresh $|0\rangle$ preparations. Apply $H$, then $k$ copies of $T$ for $k=0,\ldots,7$ (zero copies means identity). Restricted access ends with a computational-basis readout. Expanded access also permits a phase-coherent final $H$ before the same readout. The detector receives the prepared qubit and records its bit. A separate controller logs the randomized setting and readout choice for later analysis. The restricted bit has $p(0)=1/2$ for every $k$ in all three models. Adding the analyzer makes, for example, $k=0$ and $k=1$ distinguishable at the detector. Model comparisons use the bit distribution conditional on the logged procedure, as in OC-R1.

| Candidate fixed before testing | Prediction with the analyzer |
|---|---|
| Finite rational-weight benchmark | Store a phase label $k$ modulo eight, advancing one step per $T$. For labels 0 through 7 the respective zero weights out of eight are $(8,7,4,1,0,1,4,7)$. Draw uniformly from eight tickets at readout. This defines a composable toy model for the stated menu. |
| Exact algebraic circuit | Compute amplitudes in $\mathbb Q(i,\sqrt{2})$, with the same $H,T$ and Born readout. The field contains the gate entries and their conjugates. It gives $p_k=(1+\cos(k\pi/4))/2$. |
| Standard QM | Compose the same ideal matrices on $\mathbb C^2$. The field embedding preserves all sums, products and conjugations used here, hence every transcript law coincides with the algebraic model for these settings and the same sampling assumptions. |

For $k=1$ the expanded predictions are $7/8$ and $(2+\sqrt{2})/4$, a gap of about 0.02145. The even settings supply controls with shared predictions of 1, 1/2, 0 and 1/2. Expose randomized settings and recorded bits to the analysis. Keep simulator state and exact amplitudes outside the observer's transcript.

**Decision rule for a future run.** Before collecting held-out trials, freeze the table, gate definitions and apparatus calibration. As one design, take 50,000 fresh independent shots per expanded setting. Require a separately justified bound of 0.001 on the absolute probability shift per setting from preparation, phase and readout errors. If that bound cannot be supported or controls reveal drift, report the comparison as inconclusive. For a simultaneous 99% sampling band across eight expanded settings, Hoeffding's bound and a union bound give half-width $\sqrt{\log(1600)/(2\cdot 50000)}$. Widen it by 0.001 for calibration. Reject a specified candidate if any observed frequency falls outside its band. At $k=1$ the two predictions are further apart than twice the widened half-width. Report every setting and allow rejection of all candidates.

This design can test the fixed rational weights. Increasing an unrestricted denominator can approximate any finite menu of binary probabilities to arbitrary precision. The algebraic model and standard QM tie exactly here, even with unlimited trials. To separate those two would require an additional physically specified operation or readout for which the models give distinct, resolvable predictions. No data have been collected for this proposal.

## Checked extension to the phase-access proposal

Allow a context to append the same number of extra $T$ gates to either preparation
before readout. With basis readout alone, all eight preparations give the same bit law.
With the final $H$ alone, five distinct probabilities occur. With a choice of suffix
and the final $H$, every pair can be separated. Both the rational and algebraic
models recover this same eight-element cycle. Standard QM realizes the algebraic
predictions exactly on this menu. The [Bend proof and exact readout check](../formal/bend2-phase-access/README.md)
give the distinguishing contexts and the link to the Born probabilities.

A stronger requirement concerns the weights themselves. Write $c_k=2p_k-1$.
The ideal Born law gives $c_k^2+c_{k+2}^2=1$ at every setting. The eight-ticket
model predicts $9/8$ at $k=1$. More generally, imposing both this unit sum and
$c_1^2=c_3^2$ exactly forces $c_1^2=1/2$, which has no rational solution for
$c_1$. These two constraints are additional assumptions on the readout. The
composition rule $T^8=I$ alone admits both models. This is a conditional
mathematical result. The finite-shot experiment above remains open.

## Ontological claims

An observer could reject a particular prediction or identify an equivalence class under the stated access. Deciding that the world itself is rational, algebraic or a completed continuum requires an additional physical argument. Neither a finite graph spectrum, a fitted ruler ratio nor a circuit frequency identifies an underlying number system.
