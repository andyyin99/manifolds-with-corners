(* Copyright (c) 2026 Andy Yin *)
(* SPDX-License-Identifier: GPL-3.0-or-later *)

repoRoot = DirectoryName[DirectoryName[ExpandFileName[$InputFileName]]];
buildRoot = FileNameJoin[{repoRoot, "build"}];
stagingParent = FileNameJoin[{buildRoot, "staging"}];
stagingRoot = FileNameJoin[{stagingParent, "ManifoldsWithCorners"}];
builtPacletRoot = FileNameJoin[{buildRoot, "ManifoldsWithCorners"}];
parallelKernelsWereRunning = ParallelKernels[] =!= {};

Needs["PacletTools`"];

cleanupEvaluation[] := Module[{},
  Quiet[PacletDirectoryUnload[buildRoot]];
  If[
    !parallelKernelsWereRunning && ParallelKernels[] =!= {},
    CloseKernels[]
  ];
  If[Head[$FrontEnd] === FrontEndObject,
    Developer`UninstallFrontEnd[]
  ];
  Pause[2]
];

fail[message__] := (
  Print[message];
  cleanupEvaluation[];
  Exit[1]
);

extensionFiles = DeleteDuplicates@Cases[
  Values@PacletExtensionFiles[repoRoot, "Relative" -> True],
  path_String :> path,
  Infinity
];
sourceFiles = Prepend[
  Select[extensionFiles, FileNameTake[#] =!= ".DS_Store" &],
  "PacletInfo.wl"
];

If[DirectoryQ[stagingParent],
  DeleteDirectory[stagingParent, DeleteContents -> True]
];
CreateDirectory[stagingRoot, CreateIntermediateDirectories -> True];

Scan[
  Function[relativePath,
    sourcePath = FileNameJoin[{repoRoot, relativePath}];
    targetPath = FileNameJoin[{stagingRoot, relativePath}];
    If[!DirectoryQ[DirectoryName[targetPath]],
      CreateDirectory[
        DirectoryName[targetPath],
        CreateIntermediateDirectories -> True
      ]
    ];
    CopyFile[sourcePath, targetPath, OverwriteTarget -> True]
  ],
  sourceFiles
];

result = PacletBuild[stagingRoot, buildRoot];
If[DirectoryQ[stagingParent],
  DeleteDirectory[stagingParent, DeleteContents -> True]
];

If[FailureQ[result],
  fail["ManifoldsWithCorners paclet build failed: ", result]
];

archive = result["PacletArchive"];
requiredFiles = {
  "LICENSE",
  "CITATION.cff",
  "ManifoldsWithCorners/Kernel/ManifoldsWithCorners.wl",
  "ManifoldsWithCorners/Kernel/init.wl",
  "Documentation/English/Guides/ManifoldsWithCorners.nb",
  "Documentation/English/ReferencePages/Symbols/IndexSet.nb",
  "Documentation/English/ReferencePages/Symbols/CreateIndexSet.nb",
  "Documentation/English/ReferencePages/Symbols/SpecBAdjoint.nb",
  "Documentation/English/ReferencePages/Symbols/LiftingSequence.nb"
};
manifestFiles = Cases[
  Normal[result["PacletManifest"]],
  File[path_String] :> path,
  Infinity
];
missingFiles = Complement[requiredFiles, manifestFiles];
unexpectedMetadata = Select[
  manifestFiles,
  FileNameTake[#] === ".DS_Store" &
];

If[!StringQ[archive] || !FileExistsQ[archive],
  fail["ManifoldsWithCorners paclet build did not produce an archive: ", archive]
];

If[missingFiles =!= {},
  fail["ManifoldsWithCorners paclet archive is missing: ", Column[missingFiles]]
];

If[unexpectedMetadata =!= {},
  fail["ManifoldsWithCorners paclet archive contains ignored metadata: ", Column[unexpectedMetadata]]
];

PacletDirectoryLoad[buildRoot];
registeredLocations = Cases[
  #["Location"] & /@ PacletFind["ManifoldsWithCorners"],
  location_String :> ExpandFileName[location]
];

If[!MemberQ[registeredLocations, ExpandFileName[builtPacletRoot]],
  fail["Built ManifoldsWithCorners paclet was not registered from: ", builtPacletRoot]
];

Needs["ManifoldsWithCorners`"];
If[!NameQ["ManifoldsWithCorners`CreateIndexSet"],
  fail["ManifoldsWithCorners package did not load from the built paclet."]
];

guidePage = FileNameJoin[{
  builtPacletRoot,
  "Documentation", "English", "Guides", "ManifoldsWithCorners.nb"
}];
createIndexSetPage = FileNameJoin[{
  builtPacletRoot,
  "Documentation", "English", "ReferencePages", "Symbols",
  "CreateIndexSet.nb"
}];

If[
  !FileExistsQ[guidePage] ||
    !StringContainsQ[ReadString[guidePage], "paclet:ManifoldsWithCorners/ref/CreateIndexSet"],
  fail["Built ManifoldsWithCorners guide does not contain the CreateIndexSet documentation link."]
];

If[!FileExistsQ[createIndexSetPage],
  fail["CreateIndexSet documentation target was not built: ", createIndexSetPage]
];

Print["ManifoldsWithCorners paclet build passed."];
Print["Paclet archive: ", archive];
cleanupEvaluation[];
Exit[0];
