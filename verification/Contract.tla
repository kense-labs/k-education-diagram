---- MODULE Contract ----
\* sync: 1046d035b7c9b9da1989f367096039cf41c8a141
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@1046d03
\* anchor accepted: verification/model.k:5@1046d03
\* anchor post: verification/model.k:5@1046d03
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,5,6,11,12,14}
Observed == {4,5,6,11,12,14}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@1046d03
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
