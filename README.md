# FREIGHT-HCC: FREIGHT with a Hard Capacity Constraint for Row-Net Hypergraphs

This repository contains the code for my master's thesis at National Taiwan University:

> Ming-Yang Kao. **A Study on the Weak Penalty Issue in Streaming Hypergraph Partitioning: Focusing on FREIGHT Algorithm and the Row-Net Model** (串流超圖分割中弱懲罰問題之研究：著重於 FREIGHT 演算法和 Row-Net 模型).
> Master's thesis, Department of Computer Science and Information Engineering, National Taiwan University, 2026.
> DOI: [10.6342/NTU202601724](https://doi.org/10.6342/NTU202601724) ·
> [Full text](https://tdr.lib.ntu.edu.tw/handle/123456789/102680)

The code is a modified version of [FREIGHT](https://github.com/KaHIP/FREIGHT)
by Kamal Eyubov, Marcelo Fonseca Faraj and Christian Schulz, which is released under the MIT License.
All credit for the original algorithm and implementation goes to its authors.

## Background

The thesis proposes the **Hard Capacity Constraint (HCC)**: since the penalty term is
small under the row-net model, it is removed from the evaluation function, and
balance is enforced by a hard capacity limit on each block instead.
The thesis also introduces a data structure that efficiently selects the block
to which each incoming vertex is assigned.
In experiments on six large-scale graph datasets, HCC reduces vertex assignment time
with a small loss in partition quality.

The thesis also proposes **Pin-count based Scale Correction (PSC)**, which is not
included in this repository. PSC can be reproduced with a small modification to the
original FREIGHT code, as described in the thesis.

See the thesis for details.

## Changes from the original FREIGHT

This code is based on FREIGHT at commit 4800bb9 (March 2024). Changes made to the upstream repository after that commit (e.g. build-system updates, restreaming fixes, multipass speedups and the hMETIS converter) are not included here; see the upstream repository for the latest version of FREIGHT.

Main modifications are in `code_for_hypergraphs/`:

| File | Change |
|---|---|
| `code_for_hypergraphs/lib/partition/onepass_partitioning/floating_block.h` | Removed the penalty term from the evaluation function |
| `code_for_hypergraphs/lib/partition/onepass_partitioning/vertex_partitioning.h` | Implemented the hard capacity constraint |

In particular:

- `code_for_graphs/` is the original graph version of FREIGHT and does **not** include HCC.
- `experimental_results/` and `misc/` contain the results and slides of the original
  FREIGHT paper (SEA 2023), not the results of this thesis.

## Building

Requirements (same as the original FREIGHT):

* C++17-ready compiler
* CMake
* [SCons](http://www.scons.org/)
* [Argtable](http://argtable.sourceforge.net/)

To build, enter `code_for_hypergraphs/` and run

```shell
./compile.sh
```

or use the standard CMake build process.
The binaries are placed in `code_for_hypergraphs/deploy/`.

## Running

`freight_cut` and `freight_con` optimize for cut-net and connectivity, respectively.
To partition a hypergraph in net-list format:

```shell
./freight_con <hypergraph filename> --k=<number of blocks>
./freight_cut <hypergraph filename> --k=<number of blocks>
```

For the full list of parameters, run `./freight_con --help` or `./freight_cut --help`.
The hypergraph format is described in
[code_for_hypergraphs/examples/README.md](code_for_hypergraphs/examples/README.md).

## Citation

If you use this code, please cite the thesis:

```bibtex
@mastersthesis{Kao2026,
  author = {Ming-Yang Kao},
  title  = {A Study on the Weak Penalty Issue in Streaming Hypergraph Partitioning:
            Focusing on {FREIGHT} Algorithm and the Row-Net Model},
  school = {National Taiwan University},
  year   = {2026},
  doi    = {10.6342/NTU202601724},
  url    = {https://tdr.lib.ntu.edu.tw/handle/123456789/102680}
}
```

and the original FREIGHT paper:

```bibtex
@InProceedings{EyubovFS23,
  author    = {Eyubov, Kamal and Fonseca Faraj, Marcelo and Schulz, Christian},
  title     = {{FREIGHT: Fast Streaming Hypergraph Partitioning}},
  booktitle = {21st International Symposium on Experimental Algorithms (SEA 2023)},
  pages     = {15:1--15:16},
  series    = {Leibniz International Proceedings in Informatics (LIPIcs)},
  volume    = {265},
  publisher = {Schloss Dagstuhl -- Leibniz-Zentrum f{\"u}r Informatik},
  year      = {2023},
  doi       = {10.4230/LIPIcs.SEA.2023.15}
}
```

## Acknowledgements

This work builds directly on [FREIGHT](https://github.com/KaHIP/FREIGHT) by
Kamal Eyubov, Marcelo Fonseca Faraj and Christian Schulz.
The thesis was supervised by Prof. Kun-Mao Chao at National Taiwan University.

## License

MIT License. The original FREIGHT code is Copyright (c) 2023 Marcelo Fonseca Faraj;
the modifications are Copyright (c) 2026 Ming-Yang Kao. See [LICENSE](LICENSE).
