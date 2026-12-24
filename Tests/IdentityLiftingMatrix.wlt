(* Copyright (c) 2026 Andy Yin *)
(* SPDX-License-Identifier: GPL-3.0-or-later *)

Get[FileNameJoin[{DirectoryName[DirectoryName[$TestFileName]], "ManifoldsWithCorners.wl"}]];

VerificationTest[
  With[{id = IdentityLiftingMatrix[3]},
    {LiftingMatrixQ[id], LiftingMatrixTargetFaces[id], LiftingMatrixSourceFaces[id],
     CollapseLiftingMatrix[id]}
  ],
  {True, Range[3], Range[3], IdentityMatrix[3]},
  TestID -> "The one-argument identity activates every face"
];

VerificationTest[
  With[{id = IdentityLiftingMatrix[4, {3, 1}]},
    {LiftingMatrixQ[id], LiftingMatrixTotalTargetFaces[id], LiftingMatrixTotalSourceFaces[id],
     LiftingMatrixTargetFaces[id], LiftingMatrixSourceFaces[id],
     Normal[LiftingMatrixSparseArray[id]]}
  ],
  {True, 4, 4, {1, 3}, {1, 3},
   {{1, Missing[], 0, Missing[]},
    {Missing[], Missing[], Missing[], Missing[]},
    {0, Missing[], 1, Missing[]},
    {Missing[], Missing[], Missing[], Missing[]}}},
  TestID -> "The identity stores zeros on the active block and leaves inactive entries missing"
];

VerificationTest[
  With[{id = IdentityLiftingMatrix[3, {}]},
    {LiftingMatrixQ[id], LiftingMatrixTargetFaces[id], LiftingMatrixSourceFaces[id],
     Normal[LiftingMatrixSparseArray[id]]}
  ],
  {True, {}, {}, ConstantArray[Missing[], {3, 3}]},
  TestID -> "An explicitly empty active set keeps the ambient dimensions"
];

With[{map = BlowUpLiftingMatrix[5, {2, 5}, PSubmanifold[5, {2, 5}, 4, 2]]},
  VerificationTest[
    IdentityLiftingMatrix[5, {2, 5}] . map,
    map,
    TestID -> "The target identity acts on the left of a rectangular lifting matrix"
  ];
  VerificationTest[
    map . IdentityLiftingMatrix[5, {2, 4, 5}],
    map,
    TestID -> "The source identity acts on the right of a rectangular lifting matrix"
  ];
];

VerificationTest[
  With[{id = IdentityLiftingMatrix[1], family = CreateIndexFamily[1, {1}, {IndexSet[{}]}]},
    {Pullback[family, id], Pushforward[family, id]}
  ],
  ConstantArray[CreateIndexFamily[1, {1}, {IndexSet[{}]}], 2],
  TestID -> "Both identity maps preserve an empty index set on a defined face"
];

VerificationTest[
  MultiBlowUpLiftingMatrix[5, {4, 2}, {}],
  IdentityLiftingMatrix[5, {2, 4}],
  TestID -> "An empty blow-up sequence agrees with the identity constructor"
];

VerificationTest[
  IdentityLiftingMatrix[0],
  $Failed, {IdentityLiftingMatrix::totalFaces},
  TestID -> "An identity requires a positive ambient face count"
];

VerificationTest[
  IdentityLiftingMatrix[3/2, {1}],
  $Failed, {IdentityLiftingMatrix::totalFaces},
  TestID -> "An identity requires an integer ambient face count"
];

VerificationTest[
  IdentityLiftingMatrix[3, {1, 1}],
  $Failed, {IdentityLiftingMatrix::activeFaces},
  TestID -> "An identity rejects duplicate active faces"
];

VerificationTest[
  IdentityLiftingMatrix[3, {1, 4}],
  $Failed, {IdentityLiftingMatrix::activeFaces},
  TestID -> "An identity rejects faces outside its ambient range"
];
