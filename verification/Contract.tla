---- MODULE Contract ----
\* sync: 1f5cd8092c5cbd51996e0ff522624131dc3d2db2
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@1f5cd80
\* anchor accepted: verification/model.k:6@1f5cd80
\* anchor post: verification/model.k:6@1f5cd80
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,9,10,17,18,19,25,26,27,28,33,34,35,36,37,41,42,43,44,45,46,49,50,51,52,53,54,55,57,58,59,60,61,62,63,64}
Observed == {1,9,10,17,18,19,25,26,27,28,33,34,35,36,37,41,42,43,44,45,46,49,50,51,52,53,54,55,57,58,59,60,61,62,63,64}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@1f5cd80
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
