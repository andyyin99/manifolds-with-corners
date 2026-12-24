(* Copyright (c) 2026 Andy Yin *)
(* SPDX-License-Identifier: GPL-3.0-or-later *)

Get[FileNameJoin[{DirectoryName[DirectoryName[$TestFileName]], "ManifoldsWithCorners.wl"}]];

VerificationTest[
  {Names["ManifoldsWithCorners`IndexSetMultiply"], Names["ManifoldsWithCorners`IndexSetDivide"]},
  {{}, {}},
  TestID -> "Only arithmetic notation is exported for index set scaling"
];

With[{s = CreateIndexSet[{{-3, 1}, {z, 0}, {z, 2}}]},
  VerificationTest[
    2 s,
    CreateIndexSet[{{-6, 1}, {2 z, 2}}],
    TestID -> "Scaling exponents retains the highest logarithmic order"
  ];
  VerificationTest[
    s/2,
    CreateIndexSet[{{-3/2, 1}, {z/2, 2}}],
    TestID -> "Division by a nonzero scalar simplifies the scaled set"
  ];
  VerificationTest[
    {1 s, s/1, SimplifyIndexSet[s/1]},
    {s, s, CreateIndexSet[{{-3, 1}, {z, 2}}]},
    TestID -> "Unit scalar arithmetic preserves the input until explicit simplification"
  ];
  VerificationTest[
    With[{fam = CreateIndexFamily[1, {1}, {s}], id = IdentityLiftingMatrix[1]},
      {Pullback[fam, id], Pushforward[fam, id]}
    ],
    ConstantArray[CreateIndexFamily[1, {1}, {CreateIndexSet[{{-3, 1}, {z, 2}}]}], 2],
    TestID -> "Unit lifting coefficients still simplify repeated exponents"
  ];
];

VerificationTest[
  0 CreateIndexSet[{{Infinity, 1}, {-Infinity, 2}, {4, 0}}],
  CreateIndexSet[{{0, 2}}],
  TestID -> "Zero scaling handles infinite exponents before merging coincident orders"
];

VerificationTest[
  With[{fam = CreateIndexFamily[3, {1, 3}, {CreateIndexSet[{{5, 2}}], IndexSet[{}]}]},
    ViewIndexFamily[fam/2]
  ],
  {CreateIndexSet[{{5/2, 2}}], Missing[], IndexSet[{}]},
  TestID -> "Family division preserves empty sets and undefined faces"
];
