# The Ambient Swarm Protocol & Fractal Command Consensus

## 1. Unpredictable Routing (VRF & Poisson)
Nodes in the mesh must never create predictable traffic patterns.
*   **Verifiable Random Function (VRF):** Every time a node needs to communicate, it uses its Aura and the latest Storage Chain hash to roll a cryptographic die. This determines *which* node it talks to and *which* physical channel it uses (RF, Light, Sound, Powerline).
*   **Poisson Timing:** Heartbeats are not sent at fixed intervals. They follow a Poisson distribution (random time gaps). An eavesdropper cannot isolate a signal through frequency analysis.

## 2. Fractal Command Consensus
When a node wants to execute a complex command:
1.  The command is mathematically split into fragments.
2.  The node sends a request via an optical signal (Li-Fi) to a random neighbor.
3.  The neighbor retrieves a fragment from the Storage Chain, validates it, and passes it on via ultrasonic sound.
4.  The next node uses RF to pass the next fragment.
5.  No single node ever sees the whole command. The command only exists when assembled in the TEE (Ephemeral Code Composition) for a microsecond before execution and zeroization.

## 3. The Ambient Swarm (Hiding in the Noise)
Nodes do not scream "I am here". They communicate by embedding their encrypted signals into the ambient noise of the environment (background radiation, power grid fluctuations). 
To an outside observer, the network is just a chaotic background noise. It is mathematically impossible to distinguish between a node executing a command and the natural noise of the environment.
