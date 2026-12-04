```tla
---------------------------- MODULE DNSMesh ----------------------------
EXTENDS Naturals, Sequences

CONSTANTS Nodes, TGOAuthorized, Attacker, ECHO_THRESHOLD

VARIABLES 
    role,              \* Role of each node
    threats,           \* Detected threats
    sei_results,       \* Fingerprints
    tgo_checks,        \* TGO authorization status
    echo_active,       \* Is Ghost Echo running?
    z6_violations,     \* Z6 breach count
    frozen_nodes       \* Frozen nodes (blacklist)

vars == <<role, threats, sei_results, tgo_checks, echo_active, z6_violations, frozen_nodes>>

\* ============================================
\* TYPE INVARIANTS
\* ============================================
TypeInvariant ==
    /\ role \in [Nodes -> {"Idle", "Passive", "Scanning", "ActiveDefense", "Frozen"}]
    /\ threats \in [Nodes -> SUBSET 0..10]
    /\ sei_results \in [Nodes -> SUBSET 0..10]
    /\ tgo_checks \in [Nodes -> SUBSET 0..10]
    /\ echo_active \in [Nodes -> BOOLEAN]
    /\ z6_violations \in [Nodes -> Nat]
    /\ frozen_nodes \in SUBSET Nodes

\* ============================================
\* INITIAL STATE
\* ============================================
Init ==
    /\ role = [n \in Nodes |-> "Idle"]
    /\ threats = [n \in Nodes |-> {}]
    /\ sei_results = [n \in Nodes |-> {}]
    /\ tgo_checks = [n \in Nodes |-> {}]
    /\ echo_active = [n \in Nodes |-> FALSE]
    /\ z6_violations = [n \in Nodes |-> 0]
    /\ frozen_nodes = {}

\* ============================================
\* ACTIONS
\* ============================================
ScanSignal(n) ==
    /\ role[n] = "Idle"
    /\ role' = [role EXCEPT ![n] = "Scanning"]
    /\ UNCHANGED <<threats, sei_results, tgo_checks, echo_active, z6_violations, frozen_nodes>>

IdentifySender(n, threat_id) ==
    /\ role[n] = "Scanning"
    /\ sei_results' = [sei_results EXCEPT ![n] = @ \cup {threat_id}]
    /\ tgo_checks' = [tgo_checks EXCEPT ![n] = @ \cup {threat_id}]
    /\ role' = [role EXCEPT ![n] = "Passive"]
    /\ UNCHANGED <<threats, echo_active, z6_violations, frozen_nodes>>

\* CRITICAL SAFETY: Ghost Echo only if sender is NOT TGO-authorized
ActivateGhostEcho(n, threat_id) ==
    /\ role[n] = "Passive"
    /\ threat_id \in sei_results[n]
    /\ threat_id \notin tgo_checks[n]  \* <-- SAFETY GUARD
    /\ role' = [role EXCEPT ![n] = "ActiveDefense"]
    /\ echo_active' = [echo_active EXCEPT ![n] = TRUE]
    /\ UNCHANGED <<threats, sei_results, tgo_checks, z6_violations, frozen_nodes>>

DeactivateGhostEcho(n) ==
    /\ echo_active[n] = TRUE
    /\ echo_active' = [echo_active EXCEPT ![n] = FALSE]
    /\ role' = [role EXCEPT ![n] = "Passive"]
    /\ UNCHANGED <<threats, sei_results, tgo_checks, z6_violations, frozen_nodes>>

\* Z6 VIOLATION: Attempt to attack TGO-authorized sensor
Z6Violation(n) ==
    /\ role[n] = "Passive"
    /\ \E t \in threats[n] : t \in tgo_checks[n]
    /\ \E t \in threats[n] : echo_active[n] = TRUE
    /\ z6_violations' = [z6_violations EXCEPT ![n] = @ + 1]
    /\ frozen_nodes' = frozen_nodes \cup {n}
    /\ role' = [role EXCEPT ![n] = "Frozen"]
    /\ UNCHANGED <<threats, sei_results, tgo_checks, echo_active>>

FreezeNode(n) ==
    /\ n \in frozen_nodes
    /\ role' = [role EXCEPT ![n] = "Frozen"]
    /\ echo_active' = [echo_active EXCEPT ![n] = FALSE]
    /\ UNCHANGED <<threats, sei_results, tgo_checks, z6_violations, frozen_nodes>>

\* ============================================
\* NEXT STATE RELATION
\* ============================================
Next ==
    \/ \E n \in Nodes : ScanSignal(n)
    \/ \E n \in Nodes, t \in 0..10 : IdentifySender(n, t)
    \/ \E n \in Nodes, t \in 0..10 : ActivateGhostEcho(n, t)
    \/ \E n \in Nodes : DeactivateGhostEcho(n)
    \/ \E n \in Nodes : Z6Violation(n)
    \/ \E n \in Nodes : FreezeNode(n)

\* ============================================
\* SAFETY PROPERTIES (Must ALWAYS hold)
\* ============================================
\* 1. No node EVER attacks a TGO-authorized sensor
NoAttackOnTGO ==
    \A n \in Nodes :
        echo_active[n] = TRUE => 
            \A t \in threats[n] : t \notin tgo_checks[n]

\* 2. Frozen nodes cannot reactivate
FrozenStayFrozen ==
    \A n \in frozen_nodes : 
        role[n] = "Frozen" => role'[n] = "Frozen"

\* 3. Every Z6 violation leads to permanent freeze
ViolationMeansFreeze ==
    \A n \in Nodes :
        z6_violations[n] > 0 => n \in frozen_nodes

\* ============================================
\* LIVENESS PROPERTIES (Must EVENTUALLY happen)
\* ============================================
\* If a threat is detected, an authorized node eventually deactivates it
EventuallyResolved ==
    \A n \in Nodes :
        echo_active[n] = TRUE ~> echo_active[n] = FALSE

\* ============================================
\* SPECIFICATION
\* ============================================
Spec == Init /\ [][Next]_vars 
    /\ NoAttackOnTGO 
    /\ ViolationMeansFreeze
    /\ EventuallyResolved

=============================================================================
```

---------------------------- MODULE Transition ----------------------------
EXTENDS Naturals, Sequences

CONSTANTS Nodes, TGO_Deadline, Time

VARIABLES 
    state,              \* State of the node
    time_joined,        \* When the node joined
    z6_unprotected_accepted, \* Can this node accept pre-migration data?
    reward_multiplier,  \* First mover bonus
    early_adopter       \* Boolean

vars == <<state, time_joined, z6_unprotected_accepted, reward_multiplier, early_adopter>>

Init ==
    /\ state = "PRE_MIGRATION"
    /\ time_joined = 0
    /\ z6_unprotected_accepted = TRUE
    /\ reward_multiplier = 0
    /\ early_adopter = FALSE

\* A node tries to join the new system
JoinSystem(node_time) ==
    /\ state = "PRE_MIGRATION"
    /\ time_joined' = node_time
    /\ \/ (node_time < TGO_Deadline) ->  \* First Mover
            /\ state' = "MIGRATED_EARLY"
            /\ reward_multiplier' = 3   \* e.g., 3x multiplier
            /\ early_adopter' = TRUE
            /\ z6_unprotected_accepted' = FALSE
       \/ (node_time >= TGO_Deadline) -> \* Late Mover
            /\ state' = "MIGRATED_LATE"
            /\ reward_multiplier' = 1   \* Standard rate
            /\ early_adopter' = FALSE
            /\ z6_unprotected_accepted' = FALSE

\* The Z6 hardware enforces the deadline
Z6_Hardware_Enforce ==
    /\ state \in {"MIGRATED_EARLY", "MIGRATED_LATE"}
    /\ time_joined > TGO_Deadline
    /\ z6_unprotected_accepted' = FALSE

Next == 
    \/ \E t \in 0..100 : JoinSystem(t)
    \/ Z6_Hardware_Enforce

\* SAFETY INVARIANT
\* No node can accept unprotected data after the deadline
NoUnprotectedAfterDeadline ==
    \A t \in 0..100 :
        (t > TGO_Deadline) => z6_unprotected_accepted = FALSE

\* LIVENESS INVARIANT
\* Everyone must eventually migrate or be excluded
EventuallyMigrate ==
    (state = "PRE_MIGRATION") ~> (state \in {"MIGRATED_EARLY", "MIGRATED_LATE"})

Spec == Init /\ [][Next]_vars /\ NoUnprotectedAfterDeadline /\ EventuallyMigrate
=============================================================================
