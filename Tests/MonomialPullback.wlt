(* Copyright (c) 2026 Andy Yin *)
(* SPDX-License-Identifier: GPL-3.0-or-later *)

Get[FileNameJoin[{DirectoryName[DirectoryName[$TestFileName]], "ManifoldsWithCorners.wl"}]];

With[
  {
    monomial = Monomial[
      SparseArray[{2 -> -3/2, 5 -> 5/2, 8 -> pullbackPower}, {8}, Missing[]],
      {8, 2, 5}, 8
    ],
    matrix = LiftingMatrix[
      SparseArray[{
        {2, 1} -> 2, {2, 6} -> 1, {2, 9} -> 1/2,
        {5, 1} -> 0, {5, 6} -> 1, {5, 9} -> 0,
        {8, 1} -> 1, {8, 6} -> 0, {8, 9} -> 0
      }, {8, 9}, Missing[]],
      {5, 8, 2}, {9, 1, 6}, 8, 9
    ]
  },
  VerificationTest[
    MonomialPullback[monomial, matrix],
    CreateMonomial[{1 -> pullbackPower - 3, 6 -> 1, 9 -> -3/4}, 9],
    TestID -> "Pull back signed and symbolic exponents by global face label"
  ];
  VerificationTest[
    MonomialToIndexFamily[MonomialPullback[monomial, matrix]],
    Pullback[MonomialToIndexFamily[monomial], matrix],
    TestID -> "Monomial and family pullbacks agree for signed and symbolic exponents"
  ];
];

With[
  {
    monomial = CreateMonomial[{2 -> Infinity, 4 -> -Infinity}, 4],
    matrix = LiftingMatrix[
      SparseArray[{
        {2, 1} -> 1, {2, 3} -> 0., {2, 5} -> 0,
        {4, 1} -> 0., {4, 3} -> 2, {4, 5} -> 0.
      }, {4, 5}, Missing[]],
      {2, 4}, {1, 3, 5}, 4, 5
    ]
  },
  VerificationTest[
    MonomialPullback[monomial, matrix],
    CreateMonomial[{1 -> Infinity, 3 -> -Infinity, 5 -> 0}, 5],
    TestID -> "Exact and approximate zero coefficients skip infinite exponents"
  ];
  VerificationTest[
    MonomialToIndexFamily[MonomialPullback[monomial, matrix]],
    Pullback[MonomialToIndexFamily[monomial], matrix],
    TestID -> "Monomial and family pullbacks agree for infinities and zero columns"
  ];
];

With[
  {
    monomial = CreateMonomial[{}, 4],
    matrix = LiftingMatrix[SparseArray[{}, {4, 5}, Missing[]], {}, {5, 1}, 4, 5]
  },
  VerificationTest[
    MonomialPullback[monomial, matrix],
    CreateMonomial[{1 -> 0, 5 -> 0}, 5],
    TestID -> "An empty target yields a zero exponent on each active source face"
  ];
  VerificationTest[
    MonomialToIndexFamily[MonomialPullback[monomial, matrix]],
    Pullback[MonomialToIndexFamily[monomial], matrix],
    TestID -> "Monomial and family pullbacks agree for an empty target face set"
  ];
];

With[
  {
    monomial = CreateMonomial[{2 -> -3/2}, 4],
    matrix = LiftingMatrix[SparseArray[{}, {4, 5}, Missing[]], {2}, {}, 4, 5]
  },
  VerificationTest[
    MonomialPullback[monomial, matrix],
    CreateMonomial[{}, 5],
    TestID -> "An empty source yields a monomial with no defined faces"
  ];
  VerificationTest[
    MonomialToIndexFamily[MonomialPullback[monomial, matrix]],
    Pullback[MonomialToIndexFamily[monomial], matrix],
    TestID -> "Monomial and family pullbacks agree for an empty source face set"
  ];
];

VerificationTest[
  MonomialPullback[
    CreateMonomial[{2 -> 1}, 3],
    LiftingMatrix[SparseArray[{{2, 1} -> 1}, {2, 1}, Missing[]], {2}, {1}, 2, 1]
  ],
  $Failed, {MonomialPullback::geometry},
  TestID -> "Matching active faces still require matching ambient counts"
];

VerificationTest[
  MonomialPullback[
    Monomial[SparseArray[{}, {1}, Missing[]], {2}, 2],
    LiftingMatrix[SparseArray[{{2, 1} -> 1}, {2, 1}, Missing[]], {2}, {1}, 2, 1]
  ],
  $Failed, {MonomialPullback::args},
  TestID -> "Reject an undersized monomial array before reading exponents"
];

VerificationTest[
  MonomialPullback[
    Monomial[SparseArray[{1 -> 2, 2 -> 3}, {2}, Missing[]], {2}, 2],
    LiftingMatrix[SparseArray[{{2, 1} -> 1}, {2, 1}, Missing[]], {2}, {1}, 2, 1]
  ],
  $Failed, {MonomialPullback::args},
  TestID -> "Reject monomial entries outside the declared faces"
];

VerificationTest[
  MonomialPullback[
    CreateMonomial[{1 -> Missing["Exponent"]}, 1],
    LiftingMatrix[SparseArray[{{1, 1} -> 1}, {1, 1}, Missing[]], {1}, {1}, 1, 1]
  ],
  $Failed, {MonomialPullback::args},
  TestID -> "Reject a missing exponent on a declared face"
];

VerificationTest[
  MonomialPullback[
    CreateMonomial[{1 -> 2}, 1],
    LiftingMatrix[SparseArray[{}, {1, 1}, Missing[]], {1}, {1}, 1, 1]
  ],
  $Failed, {MonomialPullback::args},
  TestID -> "Reject a lifting matrix with a missing active entry"
];

Do[
  With[{entry = coefficient},
    VerificationTest[
      MonomialPullback[
        CreateMonomial[{1 -> 2}, 1],
        LiftingMatrix[SparseArray[{{1, 1} -> entry}, {1, 1}, Missing[]], {1}, {1}, 1, 1]
      ],
      $Failed, {MonomialPullback::coeffs},
      TestID -> "Reject unsupported coefficient " <> ToString[entry, InputForm]
    ]
  ],
  {coefficient, {-1, 1 + I, Infinity, pullbackCoefficient}}
];
