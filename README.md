# Do-Not-Sense Mesh (DNS-Mesh)
**The Physical Layer Privacy Shield for the 6G Era**

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.XXXXXXXXX.svg)](https://doi.org/10.5281/zenodo.XXXXXXXXX)
*(Ersetze XXXXXX später mit der echten DOI)*

## The Core Problem
With the rollout of 6G and ISAC (Integrated Sensing and Communication), the physical space becomes a surveillance grid. Every device becomes a radar target. The current approach of "jamming" is illegal and disrupts critical infrastructure.

## The Solution: Zero Trust in the Air
The DNS-Mesh is a decentralized, cooperative defense network. It gives users absolute sovereignty over their physical presence. It uses **RF-Fingerprinting (SEI)** to identify sensors. If a sensor is not authorized by the TGO, the mesh generates a **"Ghost Echo"** (destructive interference + synthetic diffusion noise) that makes the user physically invisible to the radar, without jamming the network.

## Ecosystem Integration
This repository is the physical enforcement arm of a four-part ecosystem:
1.  **[ITS Framework (Concept DOI: 10.5281/zenodo.24055640)](https://doi.org/10.5281/zenodo.24055640):** Defines the Aura (Biography Fragment) and the Z6 Hardware rules.
2.  **[TGO Framework (Concept DOI: 10.5281/zenodo.24056813)](https://doi.org/10.5281/zenodo.24056813):** Provides the unbestechliche (incorruptible) governance and the Authorized Sensing Registry.
3.  **[ITS Art & NFT Protocol (Concept DOI: 10.5281/zenodo.24093654)](https://doi.org/10.5281/zenodo.24093654):** Defines "Creative Sanctuaries" where artists can hide from physical sensing.

## Repository Structure
*   `/DNS_MESH_SPEC.md`: The complete technical specification.
*   `/reference/src/`: Rust reference implementation (Signal processing, SEI, Ghost Echo).
*   `/spec/`: TLA+ formal verification (Proving `NoAttackOnTGO`).
*   `/hardware/`: Verilog/ASIC hardware description (Z6 safety guard & eFuse burn).
