(* Copyright (c) 2026 Andy Yin *)
(* SPDX-License-Identifier: GPL-3.0-or-later *)

repoRoot = DirectoryName[DirectoryName[ExpandFileName[$InputFileName]]];
buildRoot = FileNameJoin[{repoRoot, "build", "ManifoldsWithCorners"}];

Needs["PacletTools`"];

frontEndWasConnected = Head[$FrontEnd] === FrontEndObject;
parallelKernelsWereRunning = ParallelKernels[] =!= {};
result = PacletDocumentationBuild[repoRoot];
If[
  !parallelKernelsWereRunning && ParallelKernels[] =!= {},
  CloseKernels[]
];
If[
  !frontEndWasConnected && Head[$FrontEnd] === FrontEndObject,
  Developer`UninstallFrontEnd[]
];

If[FailureQ[result],
  Print["ManifoldsWithCorners documentation build failed: ", result];
  Exit[1];
];

expectedPages = FileNameJoin /@ {
  {buildRoot, "Documentation", "English", "Guides", "ManifoldsWithCorners.nb"},
  {buildRoot, "Documentation", "English", "ReferencePages", "Symbols", "IndexSet.nb"},
  {buildRoot, "Documentation", "English", "ReferencePages", "Symbols", "CreateIndexSet.nb"},
  {buildRoot, "Documentation", "English", "ReferencePages", "Symbols", "SpecBAdjoint.nb"},
  {buildRoot, "Documentation", "English", "ReferencePages", "Symbols", "LiftingSequence.nb"},
  {buildRoot, "Documentation", "English", "ReferencePages", "Symbols", "PushforwardConditional.nb"},
  {buildRoot, "Documentation", "English", "ReferencePages", "Symbols", "PushforwardIntegrabilityCondition.nb"}
};
missingPages = Select[expectedPages, Not@*FileExistsQ];

If[missingPages =!= {},
  Print["ManifoldsWithCorners documentation build did not produce: ", Column[missingPages]];
  Exit[1];
];

Print["ManifoldsWithCorners documentation build passed."];
Print["Built guide: ", First[expectedPages]];
