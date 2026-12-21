---- MODULE Contract ----
\* sync: 72a4cef1b23f8c36650930e4b9a3d09ae0489e51
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@72a4cef
\* anchor accepted: verification/model.k:5@72a4cef
\* anchor post: verification/model.k:5@72a4cef
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,5,6,12,13,15}
Observed == {1,2,3,4,5,6,12,13,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@72a4cef
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
