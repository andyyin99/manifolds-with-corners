# ManifoldsWithCorners

A Wolfram paclet for analysis on manifolds with corners.

The package is under active development. The API and internal data
representations may change.

## Getting started

ManifoldsWithCorners requires Wolfram Language 13.1 or later.
[Install a release](#install-a-release) to use the package in your calculations.
To work on the package itself, [load a development checkout](#load-a-development-checkout).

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

The installation persists across sessions. Try the [quick example](#quick-example)
below or run [BasicUsage.wl](Examples/BasicUsage.wl) for a few simple checks.

For a worked example, download [CompositionBCalculus.nb](Examples/CompositionBCalculus.nb).
It derives the action and composition laws for residual b-operators. Open the
notebook in a fresh kernel and choose **Evaluation → Evaluate Notebook**.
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

Registration lasts for the current kernel session. After editing the package,
restart the kernel and repeat these three lines to pick up your changes.
You can test edits without building or installing a new archive.

If you also have a release installed, use `FindFile` to check which copy
Mathematica will load.

```wl
FindFile["ManifoldsWithCorners`"]
```

For development, the path should point to `ManifoldsWithCorners/Kernel/init.wl`
inside your checkout. To switch back to the installed release, start a fresh
kernel and run only ``Needs["ManifoldsWithCorners`"]``.

## Documentation

After either setup, run this command in Mathematica to open the package guide.

```wl
SystemOpen["paclet:ManifoldsWithCorners/guide/ManifoldsWithCorners"]
```

You can also search for installed documentation in the Documentation Center
or request help for a documented symbol, for example `?CreateIndexSet`.

## Quick Example

After loading the package, create a monomial and convert it to an index family.

```wl
alpha = CreateMonomial[{1 -> a, 2 -> 0}, 2];
fam = MonomialToIndexFamily[alpha];

MonomialQ[alpha]
IndexFamilyQ[fam]
```

The multiorder discards logarithmic orders and duplicate exponents. It keeps
exponents in order of first occurrence without simplifying them.

```wl
indices = CreateIndexSet[{{a, 0}, {b, 1}, {a, 2}}];
MultiorderFromIndexSet[indices]
(* {a, b} *)

indexFamily = CreateIndexFamily[3, {1, 3}, {indices, IndexSet[{}]}];
MultiorderFamilyFromIndexFamily[indexFamily]
(* {{a, b}, Missing[], {}} *)
```

The multiorder family is a list indexed by the ambient face labels. An empty
index set gives `{}`, while an undefined face remains `Missing[]`.

`Pullback` and `Pushforward` require a valid `IndexSet` at every defined face,
even when all its matrix coefficients are zero. If a defined face has missing
or invalid data, the operation reports the affected labels and returns
`$Failed`. Use `IndexSet[{}]` to specify vanishing to infinite order.

The following example constructs the lifting matrix for a blow-up.

```wl
p = PSubmanifold[3, {1, 2}, 3, 2];
lm = BlowUpLiftingMatrix[3, {1, 2}, p];

LiftingMatrixQ[lm]
CollapseLiftingMatrix[lm]
```

For a concrete `PSubmanifold`, `codim` must be an integer at least as large as
the number of faces in its locus. You can also use a symbolic scalar.

```wl
pSymbolic = PSubmanifold[4, {1, 2}, 3, n + 1];
JacobianOfBlowUp[4, {1, 2}, pSymbolic]
```

The package carries symbolic codimensions through Jacobian calculations without
assuming constraints on the symbols. When you assign values to the parameters,
check that the codimension is an integer and satisfies the geometric lower bound.

## Face Geometry

The package treats collections of active or defined faces as sets.
Package constructors and accessors use sorted lists as the canonical external
representation, duplicate face labels are invalid, and geometry checks ignore
input list order. Lifting-matrix calculations align rows and columns by their
global integer face labels before composing maps.

`IdentityLiftingMatrix[m]` constructs the identity on all `m` faces. Pass a
list of active labels as the second argument to keep a larger ambient face
count. Entries outside the active block remain `Missing[]`.

```wl
id = IdentityLiftingMatrix[1];
CollapseLiftingMatrix[id]
(* {{1}} *)

id24 = IdentityLiftingMatrix[5, {2, 4}];
CollapseLiftingMatrix[id24]
(* {{1, 0}, {0, 1}} *)
```

Every face in a blow-up center's locus must be active at that step. For
example, if the initial faces are `{1, 2, 3, 10}`, a center on `{4, 10}`
can be used after an earlier blow-up creates face `4`. Reserving label `4`
in the ambient face count does not activate it. If a center refers to an
inactive face, the lifting matrix and Jacobian operations report the missing
labels and return `$Failed`. A sequence also reports the failing step.

For a source index family already expressed in the b-density convention,
[`PushforwardConditional`](Documentation/English/ReferencePages/Symbols/PushforwardConditional.nb)
returns the pushforward subject to fibre integrability.
[`PushforwardIntegrabilityCondition`](Documentation/English/ReferencePages/Symbols/PushforwardIntegrabilityCondition.nb)
returns the condition itself. Both accept `Assumptions` for symbolic exponents.

## Development

The implementation lives in [the kernel package](ManifoldsWithCorners/Kernel/ManifoldsWithCorners.wl).
The top-level [ManifoldsWithCorners.wl](ManifoldsWithCorners.wl) is a convenience loader
for scripts and tests that read the source directly.

The **Preview** button in the [source guide](Documentation/English/Guides/ManifoldsWithCorners.nb)
builds an unsaved page. Its links open the documentation for the installed or
registered ManifoldsWithCorners paclet.

For releases, [Build/BuildPaclet.wls](Build/BuildPaclet.wls) stages the paclet
files, builds the archive in `build/` and checks the package and documentation.
Run it in a separate kernel because it calls `Exit`. On case-insensitive
filesystems, `Build/` and `build/` are the same directory. When cleaning up,
remove only the generated files so you keep the script.

To build the paclet directly in Mathematica, use the `repo` directory from
the [development setup](#load-a-development-checkout).

```wl
Needs["PacletTools`"];
result = PacletBuild[repo];
result["PacletArchive"]
```

To test the archive as a user would, start a fresh kernel and follow
[Install a release](#install-a-release) with the path returned by the build.

[Tests/SmokeTest.wls](Tests/SmokeTest.wls) runs the smoke tests.
[Tests/Documentation.wlt](Tests/Documentation.wlt) checks the guide's Preview
links, reference-page targets and examples.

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

Citation is a scholarly request and is optional under the license.

## License

Copyright (c) 2026 Andy Yin.

You may redistribute and modify ManifoldsWithCorners under the
[GNU General Public License](LICENSE) as published by the Free Software
Foundation, either version 3 or, at your option, any later version
(`GPL-3.0-or-later`). This covers the package, documentation, examples, tests
and build scripts. The package comes without warranty to the extent permitted
by law.
