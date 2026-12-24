(* Copyright (c) 2026 Andy Yin *)
(* SPDX-License-Identifier: GPL-3.0-or-later *)

Get[FileNameJoin[{DirectoryName[DirectoryName[$TestFileName]], "ManifoldsWithCorners.wl"}]];

With[
  {
    missingFrontFace = PSubmanifold[3, {1}],
    center = PSubmanifold[3, {1}, 2, 1]
  },
  VerificationTest[
    Quiet[MultiBlowUpLiftingMatrixList[3, {1}, {missingFrontFace, center}]],
    $Failed,
    TestID -> "Blow-up matrix list fails when the first center lacks a front face"
  ];
  VerificationTest[
    Quiet[MultiBlowUpLiftingMatrix[3, {1}, {missingFrontFace, center}]],
    $Failed,
    TestID -> "A failed first blow-up does not return the identity matrix"
  ];
  VerificationTest[
    Quiet[JacobianFull[3, {1}, {missingFrontFace, center}]],
    $Failed,
    TestID -> "A failed first blow-up propagates through the full Jacobian"
  ];
  VerificationTest[
    Quiet[MultiBlowUpLiftingMatrixList[3, {1}, {center, center}]],
    $Failed,
    TestID -> "A repeated front face does not return the prefix of the matrix list"
  ];
  VerificationTest[
    Quiet[MultiBlowUpLiftingMatrix[3, {1}, {center, center}]],
    $Failed,
    TestID -> "A repeated front face does not return the first blow-up matrix"
  ];
  VerificationTest[
    Quiet[JacobianFull[3, {1}, {center, center}]],
    $Failed,
    TestID -> "A repeated front face fails the full Jacobian"
  ];
];

VerificationTest[
  MultiBlowUpLiftingMatrixList[4, {1, 3}, {}],
  {},
  TestID -> "An empty blow-up sequence returns an empty matrix list"
];

VerificationTest[
  With[{matrix = MultiBlowUpLiftingMatrix[4, {1, 3}, {}]},
    {LiftingMatrixQ[matrix], LiftingMatrixTotalTargetFaces[matrix],
     LiftingMatrixTotalSourceFaces[matrix], LiftingMatrixTargetFaces[matrix],
     LiftingMatrixSourceFaces[matrix], CollapseLiftingMatrix[matrix]}
  ],
  {True, 4, 4, {1, 3}, {1, 3}, IdentityMatrix[2]},
  TestID -> "An empty blow-up sequence gives the identity on its active faces"
];

VerificationTest[
  JacobianFull[4, {1, 3}, {}],
  CreateMonomial[{1 -> 0, 3 -> 0}, 4],
  TestID -> "An empty blow-up sequence has zero Jacobian exponents"
];

(* Raw construction bypasses the checks in CreateIndexFamily. *)
With[
  {
    family = IndexFamily[SparseArray[{}, {1}, Missing[]], {1}, 1],
    id = IdentityLiftingMatrix[1]
  },
  VerificationTest[
    Pullback[family, id],
    $Failed, {Pullback::indexSets},
    TestID -> "Pullback rejects a missing index set on a defined face"
  ];
  VerificationTest[
    Pushforward[family, id],
    $Failed, {Pushforward::indexSets},
    TestID -> "Pushforward rejects a missing index set on a defined face"
  ];
];

With[
  {
    family = IndexFamily[SparseArray[{2 -> IndexSet[{}]}, {4}, Missing[]], {2, 4}, 4],
    matrix = LiftingMatrix[
      SparseArray[{{2, 2} -> 1, {2, 4} -> 0, {4, 2} -> 0, {4, 4} -> 0}, {4, 4}, Missing[]],
      {2, 4}, {2, 4}, 4, 4
    ]
  },
  VerificationTest[
    Pullback[family, matrix],
    $Failed, {Pullback::indexSets},
    TestID -> "Pullback checks the defined face even for an all-zero row"
  ];
  VerificationTest[
    Pushforward[family, matrix],
    $Failed, {Pushforward::indexSets},
    TestID -> "Pushforward checks the defined face even for an all-zero column"
  ];
];

With[
  {
    family = IndexFamily[SparseArray[{}, {1}, Missing[]], {2}, 2],
    id = IdentityLiftingMatrix[2, {2}]
  },
  VerificationTest[
    Pullback[family, id],
    $Failed, {Pullback::geometry},
    TestID -> "Pullback rejects an undersized family before reading a defined face"
  ];
  VerificationTest[
    Pushforward[family, id],
    $Failed, {Pushforward::geometry},
    TestID -> "Pushforward rejects an undersized family before reading a defined face"
  ];
];

With[
  {
    family = CreateIndexFamily[4, {2, 4}, {IndexSet[{}], CreateIndexSet[{{3, 1}}]}],
    id = IdentityLiftingMatrix[4, {2, 4}]
  },
  VerificationTest[
    {Pullback[family, id], Pushforward[family, id]},
    {family, family},
    TestID -> "Both maps preserve empty index sets and leave undefined faces missing"
  ];
];

With[
  {
    family = CreateIndexFamily[1, {1}, {CreateIndexSet[{{3, 2}}]}],
    matrix = LiftingMatrix[
      SparseArray[{{1, 1} -> Unique["coefficient"]}, {1, 1}, Missing[]],
      {1}, {1}, 1, 1
    ]
  },
  VerificationTest[
    Pullback[family, matrix],
    $Failed, {Pullback::coeffs},
    TestID -> "Family pullback diagnoses an undecidable coefficient"
  ];
  VerificationTest[
    Pushforward[family, matrix],
    $Failed, {Pushforward::coeffs},
    TestID -> "Family pushforward diagnoses an undecidable coefficient"
  ];
];

With[
  {
    family = CreateIndexFamily[2, {1, 2}, CreateIndexSet /@ {{{3, 2}}, {{7, 1}}}],
    matrix = LiftingMatrix[
      SparseArray[{{1, 1} -> 1/2, {1, 2} -> 0, {2, 1} -> 0., {2, 2} -> 0},
        {2, 2}, Missing[]],
      {1, 2}, {1, 2}, 2, 2
    ]
  },
  VerificationTest[
    Pullback[family, matrix],
    CreateIndexFamily[2, {1, 2}, CreateIndexSet /@ {{{3/2, 2}}, {{0, 0}}}],
    TestID -> "Family pullback retains positive fractions and skips zero coefficients"
  ];
  VerificationTest[
    Pushforward[family, matrix],
    CreateIndexFamily[2, {1, 2}, CreateIndexSet /@ {{{6, 2}}, {}}],
    TestID -> "Family pushforward retains positive fractions and skips zero coefficients"
  ];
];

With[
  {
    active = {1, 2, 3, 10},
    make4 = PSubmanifold[10, {1, 2, 3}, 4, 3],
    make5 = PSubmanifold[10, {1, 2}, 5, 2],
    make8 = PSubmanifold[10, {4, 10}, 8, 2]
  },
  VerificationTest[
    BlowUpLiftingMatrix[10, active, make8],
    $Failed, {BlowUpLiftingMatrix::inactive},
    TestID -> "A lifting matrix rejects a center on an inactive face"
  ];
  VerificationTest[
    JacobianOfBlowUp[10, active, make8],
    $Failed, {JacobianOfBlowUp::inactive},
    TestID -> "A single Jacobian rejects a center on an inactive face"
  ];
  VerificationTest[
    MultiBlowUpLiftingMatrixList[10, active, {make5, make8, make4}],
    $Failed, {BlowUpLiftingMatrix::inactive, MultiBlowUpLiftingMatrixList::step},
    TestID -> "A face created later cannot be used in an earlier center"
  ];
  VerificationTest[
    MultiBlowUpLiftingMatrix[10, active, {make5, make8, make4}],
    $Failed, {BlowUpLiftingMatrix::inactive, MultiBlowUpLiftingMatrixList::step},
    TestID -> "The composed matrix rejects a premature front face reference"
  ];
  VerificationTest[
    JacobianFull[10, active, {make5, make8, make4}],
    $Failed, {BlowUpLiftingMatrix::inactive, MultiBlowUpLiftingMatrixList::step},
    TestID -> "The full Jacobian rejects a premature front face reference"
  ];
  VerificationTest[
    JacobianFull[10, {1, 2, 3}, {make4, make8}],
    $Failed, {BlowUpLiftingMatrix::inactive, MultiBlowUpLiftingMatrixList::step},
    TestID -> "A reserved label is not active merely because it is in range"
  ];
  VerificationTest[
    With[{matrix = MultiBlowUpLiftingMatrix[10, active, {make4, make8}]},
      Normal[LiftingMatrixSparseArray[matrix]][[active, 8]]
    ],
    {1, 1, 1, 1},
    TestID -> "A later center can use a face introduced by an earlier blow-up"
  ];
  VerificationTest[
    MonomialValue[JacobianFull[10, active, {make4, make8}], 8],
    3,
    TestID -> "A later front face inherits the earlier Jacobian exponent"
  ];
];

VerificationTest[
  MonomialValue[JacobianOfBlowUp[4, {1}, PSubmanifold[4, {}, 3, 2]], 3],
  1,
  TestID -> "An interior blow-up can have an empty face locus"
];
