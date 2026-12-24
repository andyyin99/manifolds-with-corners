(* Copyright (c) 2026 Andy Yin *)
(* SPDX-License-Identifier: GPL-3.0-or-later *)

Get[FileNameJoin[{DirectoryName[DirectoryName[$TestFileName]], "ManifoldsWithCorners.wl"}]];

VerificationTest[
  AllTrue[Join @@ Table[Tuples[{0, 1, 2, Missing[]}, n], {n, 1, 3}],
    Function[arr,
      With[{ls = CreateLiftingSequence[arr, 2]},
        LiftingSequenceQ[ls] &&
          ls === CreateLiftingSequence[SparseArray[arr, Automatic, Missing[]], 2]
      ]
    ]
  ],
  True,
  TestID -> "Dense and sparse construction agree on all 84 short face sequences"
];

VerificationTest[
  With[{lm = LiftingSequenceToLiftingMatrix[CreateLiftingSequence[{3, Missing[], 0}, 4]]},
    {LiftingMatrixQ[lm], LiftingMatrixSourceFaces[lm], LiftingMatrixTargetFaces[lm],
     Normal[LiftingMatrixSparseArray[lm]]}
  ],
  {True, {1, 3}, {1, 2, 3},
   {{0, Missing[], 0}, {0, Missing[], 0}, {1, Missing[], 0},
    {Missing[], Missing[], Missing[]}}},
  TestID -> "Skipped target labels have zero rows and later ambient targets stay undefined"
];

VerificationTest[
  LiftingSequenceToLiftingMatrix[
    CreateLiftingSequence[SparseArray[{4 -> 0, 1 -> 2}, {4}, Missing[]], 2]],
  LiftingSequenceToLiftingMatrix[CreateLiftingSequence[{2, Missing[], Missing[], 0}, 2]],
  TestID -> "Sparse rule order does not change the face map"
];

VerificationTest[
  CreateLiftingSequence[{Missing[], Missing[]}, 3],
  LiftingSequence[2, 3, {}, {}, SparseArray[{}, {2}, Missing[]]],
  TestID -> "A nonempty source can have no defined faces"
];

VerificationTest[
  CreateLiftingSequence[{0, Missing[]}, 3],
  LiftingSequence[2, 3, {1}, {}, SparseArray[{1 -> 0}, {2}, Missing[]]],
  TestID -> "Zero defines a source face without defining a target"
];

VerificationTest[
  CreateLiftingSequence[{}, 2],
  $Failed, {CreateLiftingSequence::rank},
  TestID -> "Reject an empty source before converting it to a sparse vector"
];

VerificationTest[
  CreateLiftingSequence[{1 -> 2}, 2],
  $Failed, {CreateLiftingSequence::values},
  TestID -> "Reject dense rules before SparseArray can interpret them as positions"
];

VerificationTest[
  CreateLiftingSequence[SparseArray[{1, 0}], 2],
  $Failed, {CreateLiftingSequence::background},
  TestID -> "Reject the default zero background"
];

VerificationTest[
  CreateLiftingSequence[SparseArray[{1, 0}, Automatic, 1], 2],
  $Failed, {CreateLiftingSequence::background},
  TestID -> "Reject a positive background"
];

Do[
  With[{input = If[sparse, SparseArray[#, Automatic, Missing[]] &, Identity],
        kind = If[sparse, "Sparse", "Dense"]},
    VerificationTest[
      CreateLiftingSequence[input[{1}], 0],
      $Failed, {CreateLiftingSequence::positive},
      TestID -> kind <> " input requires a positive target count"
    ];
    VerificationTest[
      CreateLiftingSequence[input[{1}], 3/2],
      $Failed, {CreateLiftingSequence::positive},
      TestID -> kind <> " input requires an integer target count"
    ];
    VerificationTest[
      CreateLiftingSequence[input[{{1}}], 1],
      $Failed, {CreateLiftingSequence::rank},
      TestID -> kind <> " matrix is not a face sequence"
    ];
    VerificationTest[
      CreateLiftingSequence[input[{4}], 3],
      $Failed, {CreateLiftingSequence::range},
      TestID -> kind <> " input rejects a label above the ambient count"
    ];
    Do[
      VerificationTest[
        CreateLiftingSequence[input[{value}], 2],
        $Failed, {CreateLiftingSequence::values},
        TestID -> kind <> " input rejects " <> ToString[value, InputForm]
      ],
      {value, {-1, 1/2, Missing["Unknown"]}}
    ]
  ],
  {sparse, {False, True}}
];
