# Renode C# Peripheral Modeling Lab

A focused hardware-simulation laboratory built with Renode and C# to demonstrate memory-mapped peripheral modeling, register semantics, SystemBus integration, and automated validation.

## Overview

This project implements an authorial Renode peripheral model named `ShinobiControlPeripheral`.

The laboratory demonstrates:

- C# peripheral modeling
- Renode Register Framework
- `BasicDoubleWordPeripheral`
- SystemBus integration
- MMIO register semantics
- read/write and read-only fields
- register side effects
- internal peripheral state
- automated validation with Robot Framework and `renode-test`

## Memory Map

Base address: `0x40000000`  
Size: `0x100`

| Offset | Register | Access | Description |
|---|---|---|---|
| `0x00` | CONTROL | RW | Bit 0 controls ENABLE |
| `0x04` | STATUS | RO | Bit 0 exposes READY |
| `0x08` | DATA | RW | 32-bit data register |

## Functional Behavior

Writing `1` to `CONTROL.ENABLE` sets `STATUS.READY`.

Writing `0` clears `STATUS.READY`.

The `DATA` register provides 32-bit read/write storage.

## Project Structure

```text
models/
  ShinobiControlPeripheral.cs

platforms/
  shinobi_control.repl

tests/
  shinobi_control.robot

```

## Validation Evidence

### Renode MMIO Functional Validation

![Renode MMIO Validation](docs/images/renode-mmio-validation.png)

The peripheral is instantiated on the SystemBus and its memory-mapped
register behavior is validated directly through Renode.

### Automated Validation

![Renode Automated Test](docs/images/renode-automated-test-pass.png)

Automated MMIO validation executed with Robot Framework and `renode-test`.
