# Architecture: Cloud + Phone Dual Node

## Overview

This project implements a **dual-node architecture** where:
- **Cloud Node** (Alibaba Cloud server) = AI Brain + Global Memory + Heavy Computation
- **Phone Node** (Huawei Mate 60 Pro) = Hardware Control + Personal Context + Edge Execution

## Architecture Diagram

```
┌─────────────────────────────────────┐
│         Cloud Node (阿里云)          │
│  ┌──────────┐  ┌──────────────────┐ │
│  │ OpenClaw  │  │   Global Memory  │ │
│  │ Gateway   │  │   (MEMORY.md)    │ │
│  └─────┬─────┘  └──────────────────┘ │
│        │                             │
│        │ Route / Forward             │
└────────┼─────────────────────────────┘
         │
         │ HTTPS / WebSocket
         │
         ▼
┌─────────────────────────────────────┐
│      Phone Node (华为 Mate 60 Pro)   │
│  ┌────────────────────────────────┐ │
│  │         Termux (ARM64)         │ │
│  │  ┌──────────┐  ┌────────────┐ │ │
│  │  │ OpenClaw  │  │ Skill Sys  │ │ │
│  │  │ Gateway   │  │ Camera/Audio│ │ │
│  │  └─────┬─────┘  └─────┬──────┘ │ │
│  │        │              │        │ │
│  │        │    ┌─────────┴──────┐ │ │
│  │        │    │ Termux:API     │ │ │
│  │        │    │ Camera/GPS/Mic │ │ │
│  │        │    └────────────────┘ │ │
│  │        └───────────────────────┘ │
│  └────────────────────────────────┘ │
└─────────────────────────────────────┘
```

## Node Comparison

| Dimension | Phone Node (Edge) | Cloud Node (Brain) |
|-----------|-------------------|-------------------|
| Location | Huawei Mate 60 Pro | Alibaba Cloud Server |
| Core Capability | Hardware Control, Personal Context | Heavy Computation, Global Memory |
| Hardware | Camera, Microphone, GPS, Sensors | None |
| Privacy | Data stays local | Data on cloud |
| Role | Executor + Perceiver (Hands & Eyes) | Brain + Memory (Mind & Heart) |

## Use Cases

### Use Case 1: Phone Captures, Cloud Analyzes

```
User: "What flower is this?"
  ↓
Phone Node: Takes photo via camera-skill
  ↓
Photo → Cloud Node → AI identifies "Peony"
  ↓
Cloud Node → Phone Node → Reply: "This is a peony"
```

### Use Case 2: Phone感知, Cloud Decision

```
Phone Node: Detects "User arrived at office" (GPS)
  ↓
Notify Cloud Node → Update status "Working mode"
  ↓
Cloud Node: Block non-urgent messages, push only important emails
```

## Cross-Platform Replication

Once the Huawei setup is complete, the same architecture can be replicated to:

| Platform | Difficulty | Notes |
|----------|-----------|-------|
| Android Phone | ⭐ Lowest | Almost 1:1 copy, only permission changes |
| Raspberry Pi | ⭐⭐ Low | Native Linux, no Termux needed |
| ESP32 | ⭐⭐⭐ Medium | Needs MQTT bridge, lightweight Node |
| iOS/iPad | ⭐⭐⭐⭐ High | Strict system limits, needs official app |
| PC/Mac | ⭐ Lowest | Out of the box support |

## Why Dual Node?

Most open-source projects treat the phone as an **isolated** server (Single Node). Our approach:

- **Others**: Phone = standalone AI
- **Us**: Phone = AI's body, Cloud = AI's brain

This distributed architecture is rare in the community and has high technical barriers.
