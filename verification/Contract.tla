---- MODULE Contract ----
\* sync: f0d128d7250a7e511c74f959dc74a38db1ca7c5c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f0d128d
\* anchor accepted: verification/model.k:5@f0d128d
\* anchor post: verification/model.k:5@f0d128d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {9,10,11,12,13,14,15,16}
Observed == {9,10,11,12,13,14,15,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f0d128d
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
