# Do-Not-Sense Mesh (DNS-Mesh)

**The Physical Layer Privacy Shield for the 6G Era**

[![Version DOI](https://img.shields.io/badge/Version%20DOI-10.5281%2Fzenodo.25455391-blue)](https://doi.org/10.5281/zenodo.25455391)
[![Concept DOI](https://img.shields.io/badge/Concept%20DOI-10.5281%2Fzenodo.24660460-lightgrey)](https://doi.org/10.5281/zenodo.24660460)

Status: Release v1.2.0

## The Core Problem

With the rollout of 6G and ISAC (Integrated Sensing and Communication), the physical space becomes a surveillance grid. Every device becomes a radar target, and every movement is analyzed by the network. The current approach of "jamming" is illegal, disrupts critical infrastructure, and violates regulatory laws.

## The Solution: Zero Trust in the Air

The DNS-Mesh is a decentralized, cooperative defense network. It gives users absolute sovereignty over their physical presence. It uses RF-Fingerprinting (SEI) to identify sensors. If a sensor is not authorized by the TGO, the mesh generates "Ghost Echo" (destructive interference + synthetic diffusion noise) that makes the user physically invisible to the radar without jamming the network.

## Ecosystem Integration

This repository is the physical enforcement arm of a five-part ecosystem. It is cryptographically and legally bound to the ITS and TGO frameworks:

1. [ITS Framework](https://github.com/its-tgo-collective/individual-tech-seal-and-framework) (Concept DOI: 10.5281/zenodo.24055640): Defines the Aura (Biography Fragment) and the Z6 Hardware rules. The DNS-Mesh operates exclusively on devices with a verified ITS Hardware Root-of-Trust.
2. [TGO Framework](https://github.com/its-tgo-collective/tech-governance-organization) (Concept DOI: 10.5281/zenodo.24056813): Provides the incorruptible governance. The TGO maintains the "Authorized Sensing Registry". Unauthorized sensors are blacklisted and neutralized by the DNS-Mesh via TGO certificate enforcement.
3. [ITS Art & NFT Protocol](https://github.com/its-tgo-collective/its-art-and-nft-protocol) (Concept DOI: 10.5281/zenodo.24093654): Defines "Creative Sanctuaries". Physical artists can declare their workspaces as "Do-Not-Sense Zones" using the DNS-Mesh, ensuring physical privacy during the creative process.
4. [Neutral Federated Oracle (NFO)](https://github.com/its-tgo-collective/neutral-federated-oracle) (Concept DOI: 10.5281/zenodo.24698749): Uses physical-layer anomalies from DNS-Mesh as supplementary evidence under Multi-Eye quorum rules.
5. **DNS-Mesh (This Repo):** The physical-layer privacy shield against unauthorized 6G-ISAC sensing.

## Repository Structure

- `/DNS_MESH_SPEC.md`: The complete technical specification and threat model.
- `/reference/src/`: Rust reference implementation (Signal processing, SEI, Ghost Echo).
- `/spec/`: TLA+ formal verification (Proving the `NoAttackOnTGO` invariant).
- `/hardware/`: Verilog/ASIC hardware description (Z6 safety guard & eFuse burn).

## License

- Concept and architectural texts (e.g. DNS_MESH_SPEC.md concept sections, AMBIENT_SWARM_PROTOCOL.md): CC0-1.0
- Specifications, reference implementations, hardware designs, .seal and Z6 definitions: ITS Public License v1.2.0 (see LICENSE.md)
- Names "ITS", "TGO", "Aura", "Z6": trademarks of The ITS Collective; no trademark license granted

See NOTICE.md for licensor identification, Core Intent, and contract addresses.

## Resources

- DNS-Mesh v1.2.0 (Version DOI): [10.5281/zenodo.25455391](https://doi.org/10.5281/zenodo.25455391)
- DNS-Mesh Concept (Concept DOI, always latest): [10.5281/zenodo.24660460](https://doi.org/10.5281/zenodo.24660460)
- Individual Tech Seal (ITS): [10.5281/zenodo.24055640](https://doi.org/10.5281/zenodo.24055640)
- TGO Framework: [10.5281/zenodo.24056813](https://doi.org/10.5281/zenodo.24056813)
- ITS Art & NFT Protocol: [10.5281/zenodo.24093654](https://doi.org/10.5281/zenodo.24093654)
- NFO: [10.5281/zenodo.24698749](https://doi.org/10.5281/zenodo.24698749)
