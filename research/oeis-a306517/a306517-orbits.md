# Uniqueness of the earlier certified start

1 December 2026. Asaf Steier directed the research. Codex derived the argument. See the phase-shape and growth proofs in this directory.

Let C be the positive integers with binary shape 10s00 satisfying the four-step equation F⁴(x)=W(x), where F is reverse-and-add and W is the specified growth map. Let T=F². The phase-shape and growth lemmas show T maps C to itself. Indeed the second phase has shape 10t00 and F⁴(Tx)=T(W(x))=W(Tx) by the phase transition identities. Thus T² equals W on C.

The map W is injective because its image has a prescribed inserted bit and final zero which recover the unique original word. Hence T is injective on C. If two certified starts x and y have intersecting forward trajectories, a shared point can be chosen even by taking at most one further step. It is then T^a(x)=T^b(y) for some nonnegative a,b. Cancel min(a,b) iterations by injectivity on C. One start lies on the forward trajectory of the other. Positivity of the reversed integer makes F strictly increase along positive orbits, so the smaller start is the predecessor.

Restrict to certified starts ending in 100. The growth lemma says the only possible later visit to another such start is at step two. Thus each orbit represented in this restricted class has exactly one surviving seed under the two-step pruning rule, and that is its smallest member in the class. This is a mathematical result for the explicit finite certificate predicate. Equivalence to the sequence author's intended domain and grammar, and Lean verification, remain open.
