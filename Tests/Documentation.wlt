(* Copyright (c) 2026 Andy Yin *)
(* SPDX-License-Identifier: GPL-3.0-or-later *)

(* Set Global`$ManifoldsWithCornersDocumentationRoot to check an extracted/built paclet instead. *)
BeginPackage["ManifoldsWithCornersDocumentationTests`"];
Begin["`Private`"];
root = If[ValueQ[Global`$ManifoldsWithCornersDocumentationRoot],
  Global`$ManifoldsWithCornersDocumentationRoot,
  DirectoryName[DirectoryName[$TestFileName]]
];
Get[FileNameJoin[{root, "ManifoldsWithCorners", "Kernel", "ManifoldsWithCorners.wl"}]];
docs = FileNameJoin[{root, "Documentation", "English"}];
pages = FileNames["*.nb", docs, Infinity];
guidePath = FileNameJoin[{docs, "Guides", "ManifoldsWithCorners.nb"}];
guide = Get[guidePath];
linkLabel[text_String] := text;
linkLabel[Cell[TextData[text_String], ___]] := text;
links[nb_] := Join[
  Cases[nb,
    ButtonBox[label_String, ___, (Rule | RuleDelayed)[ButtonData, uri_String], ___] /;
      StringStartsQ[uri, "paclet:ManifoldsWithCorners/"] :> {label, uri}, Infinity],
  Cases[nb,
    TemplateBox[{label_, uri_String, ___}, ___] /;
      StringStartsQ[uri, "paclet:ManifoldsWithCorners/"] :> {linkLabel[label], uri}, Infinity]
];
targetForURI[uri_] := FileNameJoin[{docs,
  StringReplace[uri, {
    "paclet:ManifoldsWithCorners/ref/" -> "ReferencePages/Symbols/",
    "paclet:ManifoldsWithCorners/guide/" -> "Guides/"
  }] <> ".nb"
}];
guideSymbols = {
  "IndexSet", "CreateIndexSet", "SpecBAdjoint", "IndexQ", "IndexSetQ",
  "IndexSetElements", "SimplifyIndexSet", "ExtendedUnion", "IndexFamily",
  "Monomial", "LiftingMatrix", "LiftingSequence", "PSubmanifold", "Pullback", "Pushforward",
  "PushforwardConditional", "PushforwardIntegrabilityCondition"
};

VerificationTest[
  Sort[DeleteDuplicates[DeleteCases[First /@ links[guide], "ManifoldsWithCorners"]]], Sort[guideSymbols],
  TestID -> "Every guide symbol has a notebook link"
];

VerificationTest[
  AllTrue[guideSymbols,
    FileExistsQ[FileNameJoin[{docs, "ReferencePages", "Symbols", # <> ".nb"}]] &],
  True, TestID -> "Every guide symbol has a reference page"
];

(* Preview builds a single, unsaved page. Inspect the displayed guide links
   themselves so an inert paclet URI inside a custom file button cannot pass. *)
If[!FreeQ[guide, Cell[_, "Categorization", ___]],
  VerificationTest[
    UsingFrontEnd@Module[{preview},
      Needs["PacletTools`" -> None];
      Needs["DocumentationBuild`" -> None];
      preview = DocumentationBuild`DocumentationBuildNotebook[DirectoryName[docs], guide, Visible -> False];
      If[Head[preview] === NotebookObject,
        WithCleanup[
          Sort@Cases[NotebookGet[preview],
            Cell[BoxData[TemplateBox[{label_, uri_String, ___}, "PackageLink", ___]], "InlineFunctionSans", ___] :>
              {linkLabel[label], uri}, Infinity],
          NotebookClose[preview]
        ],
        $Failed
      ]
    ],
    Sort[{#, "paclet:ManifoldsWithCorners/ref/" <> #} & /@ guideSymbols],
    TestID -> "Preview displays native links to all guide entries"
  ]
];

requiredExampleSymbols = {
  "Index", "IndexQ", "IndexExponent", "IndexLogarithmicOrder", "IndexSet", "IndexSetQ",
  "IndexSetElements", "SimplifyIndexSet", "ExtendedUnion", "IndexFamily", "Monomial",
  "LiftingMatrix", "LiftingSequence", "PSubmanifold", "Pullback", "Pushforward",
  "PushforwardConditional", "PushforwardIntegrabilityCondition"
};
testedExampleSymbols = {};

Do[
  With[{page = file, notebook = Get[file]},
    VerificationTest[
      AllTrue[links[notebook],
        Function[link,
          With[{target = targetForURI[Last[link]]},
            FileExistsQ[target] && FileBaseName[target] === First[link]
          ]
        ]
      ],
      True, TestID -> "Link targets: " <> FileNameTake[page]
    ];
    If[page =!= guidePath,
      VerificationTest[
        MemberQ[links[notebook], {"ManifoldsWithCorners", "paclet:ManifoldsWithCorners/guide/ManifoldsWithCorners"}],
        True, TestID -> "Return to guide: " <> FileNameTake[page]
      ]
    ];
    exampleCells = Cases[notebook, _Cell, Infinity];
    exampleInputCount = Count[exampleCells,
      Cell[BoxData[_], "Input", ___, CellTags -> "DocumentationTest", ___]
    ];
    examplePairs = Cases[Partition[exampleCells, 2, 1],
      {Cell[BoxData[input_], "Input", ___, CellTags -> "DocumentationTest", ___],
       Cell[BoxData[output_], "Output", ___]} :> {input, output}
    ];
    If[exampleInputCount > 0,
      VerificationTest[
        Length[examplePairs], exampleInputCount,
        TestID -> "Saved outputs for tagged examples: " <> FileNameTake[page]
      ]
    ];
    If[examplePairs =!= {}, AppendTo[testedExampleSymbols, FileBaseName[page]]];
    Do[
      With[{input = examplePairs[[exampleNumber, 1]], output = examplePairs[[exampleNumber, 2]],
            testID = "Saved example " <> ToString[exampleNumber] <> ": " <> FileNameTake[page]},
        VerificationTest[
          Block[{$Context = "ManifoldsWithCornersDocumentationExamples`", $ContextPath = {"ManifoldsWithCorners`", "System`"}},
            ToExpression[input, StandardForm]
          ],
          Block[{$Context = "ManifoldsWithCornersDocumentationExamples`", $ContextPath = {"ManifoldsWithCorners`", "System`"}},
            ToExpression[output, StandardForm]
          ],
          TestID -> testID
        ]
      ],
      {exampleNumber, Length[examplePairs]}
    ]
  ],
  {file, pages}
];

VerificationTest[
  Complement[requiredExampleSymbols, testedExampleSymbols],
  {}, TestID -> "Required reference pages have tested examples"
];
End[];
EndPackage[];
