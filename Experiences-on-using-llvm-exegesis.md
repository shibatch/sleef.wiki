# Foreword

In this page, I would like to write my small experiences on using llvm-exegesis.

It is a small tool pertaining to llvm. According to the [description page](https://llvm.org/docs/CommandGuide/llvm-exegesis.html), it is a benchmarking tool for measuring host machine instruction characteristics like latency, throughput, or port decomposition.

I would like to share my experiences, since I could not find any report on using this tool.

# Building the tool

I mainly use Ubuntu OS for code development. I have computers on which Ubuntu 18.04 is installed.
llvm-exegesis is automatically installed when llvm is installed via apt-get.
However, it refuses to run saying "LLVM ERROR: cannot initialize libpfm"

So, I decided to build llvm-8.0.0 myself.
After building and installing llvm-8.0.0 to the local hard drive, it started working.

```
# /opt/bin/llvm-exegesis -mode=latency -opcode-name=ADD64rr
Check generated assembly with: /usr/bin/objdump -d /tmp/snippet-25e0de.o
---
mode:            latency
key:
  instructions:
    - 'ADD64rr RDX RDX R12'
  config:          ''
  register_initial_values:
    - 'RDX=0x0'
    - 'R12=0x0'
cpu_name:        skylake-avx512
llvm_triple:     x86_64-unknown-linux-gnu
num_repetitions: 10000
measurements:
  - { key: latency, value: 1.0052, per_snippet_value: 1.0052 }
error:           ''
info:            Repeating a single implicitly serial instruction
assembled_snippet: 415448BA000000000000000049BC00000000000000004C01E24C01E24C01E24C01E24C01E24C01E24C01E24C01E24C01E24C01E24C01E24C01E24C01E24C01E24C01E24C01E2415CC3
...

```
