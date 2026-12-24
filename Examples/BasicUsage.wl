(* Copyright (c) 2026 Andy Yin *)
(* SPDX-License-Identifier: GPL-3.0-or-later *)

(* Install the ManifoldsWithCorners paclet, start a fresh kernel and choose Run Package. *)
Needs["ManifoldsWithCorners`"]

If[!MemberQ[$Packages, "ManifoldsWithCorners`"] || PacletFind["ManifoldsWithCorners"] === {},
  Print["Could not load the ManifoldsWithCorners paclet. Check that it is installed."];
  $Failed,

  Module[{monomial, family, indices, simplified, combined, passed},
    Print["ManifoldsWithCorners package file = ", FindFile["ManifoldsWithCorners`"]];

    (* The monomial x1^2 x2^(1/2) has logarithmic order zero at both faces. *)
    monomial = CreateMonomial[{1 -> 2, 2 -> 1/2}, 2];
    family = MonomialToIndexFamily[monomial];
    Print["Indices by face = ", ViewIndexFamily[family]];

    (* Each pair is {exponent, log order}. Keep the highest order at each exponent. *)
    indices = CreateIndexSet[{{2, 0}, {2, 1}, {3, 0}}];
    simplified = SimplifyIndexSet[indices];
    Print["Simplified indices = ", simplified];

    (* Exponent 2 occurs in both sets, so its new log order is 1 + 0 + 1 = 2. *)
    combined = ExtendedUnion[simplified, IndexFamilyValue[family, 1]];
    Print["Extended union with face 1 = ", combined];

    passed = MonomialQ[monomial] && IndexFamilyQ[family] &&
      MultiorderFamilyFromIndexFamily[family] === {{2}, {1/2}} &&
      simplified === CreateIndexSet[{{2, 1}, {3, 0}}] &&
      combined === CreateIndexSet[{{2, 2}, {3, 0}}];
    Print[If[TrueQ[passed], "ManifoldsWithCorners basic checks passed.", "ManifoldsWithCorners basic checks failed."]];
    TrueQ[passed]
  ]
]
