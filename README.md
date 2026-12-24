# ManifoldsWithCorners

A Wolfram paclet for analysis on manifolds with corners. Handles polyhomogeneous index sets, lifting matrices, pullbacks & pushforwards, and more.

The package is under active development and may change drastically over time!

## Getting started

ManifoldsWithCorners requires Wolfram Language 13.1 or later.
[Install a release](#install-a-release) to use the package in Wolfram Mathematica.
Advanced users can instead [load a development checkout](#load-a-development-checkout).

### Install a release

Download the `.paclet` file under **Assets** on the
[ManifoldsWithCorners releases page](https://github.com/andyyin99/manifolds-with-corners/releases).
In Mathematica, run the following command once for the release you downloaded.
Replace the example path with the full path to your file.

```wl
PacletInstall[File["/path/to/ManifoldsWithCorners-0.1.0.paclet"]]
```

Start a fresh kernel after installation. Load the package at the start of
each session.

```wl
Needs["ManifoldsWithCorners`"]
```

The installation persists across sessions. Run [BasicUsage.wl](Examples/BasicUsage.wl) for a few simple checks.

For a worked example of an application of ManifoldsWithCorners, download [CompositionBCalculus.nb](Examples/CompositionBCalculus.nb).
Open the notebook in a fresh kernel and choose **Evaluation → Evaluate Notebook**.
The first input cell loads the package.

### Load a development checkout

Clone the repository once.

```sh
git clone https://github.com/andyyin99/manifolds-with-corners.git
```

In a fresh kernel, register the directory containing `PacletInfo.wl` before
loading the package. Replace `/path/to/manifolds-with-corners` with the full
path to your checkout.

```wl
repo = ExpandFileName["/path/to/manifolds-with-corners"];
PacletDirectoryLoad[repo];
Needs["ManifoldsWithCorners`"]
```

Registration lasts for the current kernel session.

If you also have a release installed, use `FindFile` to check which copy
Mathematica will load.

```wl
FindFile["ManifoldsWithCorners`"]
```

To use the development checkout, the path should point to `ManifoldsWithCorners/Kernel/init.wl`
inside your checkout. To switch back to the installed release, start a fresh
kernel and run only ``Needs["ManifoldsWithCorners`"]``.

Note: if you build the paclet from a development checkout, run [Build/BuildPaclet.wls](Build/BuildPaclet.wls)
in a **separate kernel** because it calls `Exit`. The script also deletes
`build/staging/` and everything in it.

## Documentation

Run this command in Mathematica to open the package guide.

```wl
SystemOpen["paclet:ManifoldsWithCorners/guide/ManifoldsWithCorners"]
```

You can also search for installed documentation in the Documentation Center
or request help for a documented symbol, for example `?CreateIndexSet`.

## Citation

If you use ManifoldsWithCorners in your research, please cite the version you used.
For a development checkout, include the Git commit so others can reproduce
your calculation. GitHub's **Cite this repository** button uses
[`CITATION.cff`](CITATION.cff).

You can adapt this BibTeX entry by changing the version and year to match
your copy.

```bibtex
@misc{yinManifoldsWithCorners,
  author = {Yin, Andy},
  title  = {{ManifoldsWithCorners}},
  year   = {2026},
  note   = {A Wolfram paclet for analysis on manifolds with corners. Version 0.1.0},
  url    = {https://github.com/andyyin99/manifolds-with-corners}
}
```

## License

Copyright (c) 2026 Andy Yin.

You may redistribute and modify ManifoldsWithCorners under the
[GNU General Public License](LICENSE) as published by the Free Software
Foundation, either version 3 or, at your option, any later version
(`GPL-3.0-or-later`). This covers the package, documentation, examples, tests
and build scripts. The package comes without warranty to the extent permitted
by law.
