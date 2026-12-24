(* Copyright (c) 2026 Andy Yin *)
(* SPDX-License-Identifier: GPL-3.0-or-later *)

repoRoot = DirectoryName[DirectoryName[$InputFileName]];

Get[FileNameJoin[{repoRoot, "ManifoldsWithCorners.wl"}]];

symbolicIndexSet = CreateIndexSet[{{a, 0}, {b, 1}, {c, 2}}];
numericIndexSet = CreateIndexSet[{{-3/2, 0}, {2, 4}, {5.25, 1}}];
preservedIndexSet = CreateIndexSet[{{a, 0}, {a, 2}, {a, 1}}];
invalidIndexSetPair = Quiet[
  CreateIndexSet[{{a, 0}, {b, 1, 2}}],
  {CreateIndexSet::pairs}
];
invalidIndexSetOuterShape = Quiet[
  CreateIndexSet[a],
  {CreateIndexSet::pairs}
];
invalidIndexSetLogOrder = Quiet[
  CreateIndexSet[{{a, -1}}],
  {CreateIndexSet::indices}
];
boundarySpectrum = CreateIndexSet[{{z, 0}, {z, 2}, {beta + 1, 1}, {-3/2, 4}}];
adjointBoundarySpectrum = SpecBAdjoint[boundarySpectrum];
realWeightAdjointBoundarySpectrum = SpecBAdjoint[boundarySpectrum, 3/4];
complexWeightAdjointBoundarySpectrum = SpecBAdjoint[boundarySpectrum, 1 + I];
orderedIndexSet = IndexSet[{Index[-1, 0], Index[2, 1], Index[3, 0]}];
positiveIndexPairs = Cases[
  IndexSetElements[orderedIndexSet],
  (Index[z_, p_] /; TrueQ[z > 0]) :> {z, p}
];
selectionSource = IndexSet[{
  Index[2, 1],
  Index[-1, 0],
  Index[2, 1],
  Index[3, 0],
  Index[4, 2]
}];
selectionSourceSnapshot = selectionSource;
positiveSet = Select[selectionSource, TrueQ[IndexExponent[#] > 0] &];
logarithmicSet = Select[selectionSource, TrueQ[IndexLogarithmicOrder[#] >= 1] &];
limitedPositiveSet = Select[selectionSource, TrueQ[IndexExponent[#] > 0] &, 2];
nonTrueSet = Select[selectionSource, Function[idx, undecidable]];
emptySelection = Select[selectionSource, False &];
alpha = CreateMonomial[{1 -> a, 2 -> 0}, 2];
alphaLarge = CreateMonomial[{2 -> b, 4 -> c}, 5];
reducedAlpha = ReduceMonomial[alphaLarge, {2}, 3];
invalidReducedAlpha = Quiet[ReduceMonomial[alphaLarge, {4}, 3], {ReduceMonomial::totalFaces}];
fam = MonomialToIndexFamily[alpha];
famA = CreateIndexFamily[
  3,
  {1},
  {IndexSet[{Index[a, 0], Index[b, 1]}]}
];
famB = CreateIndexFamily[
  3,
  {1, 2},
  {IndexSet[{Index[c, 2]}], IndexSet[{Index[d, 0]}]}
];
famRagged = CreateIndexFamily[
  2,
  {1, 2},
  {IndexSet[{Index[a, 0]}], IndexSet[{Index[b, 1], Index[c, 2]}]}
];
multiorderFamily = CreateIndexFamily[5, {4, 2}, {selectionSource, IndexSet[{}]}];
famSum = famA + famB;
famUnion = ConcatenateIndexFamilies[famA, famB];
pFold = PSubmanifold[3, {1, 2}, 3, 2];
lm = BlowUpLiftingMatrix[3, {1, 2}, pFold];
symbolicPFolds = {
  PSubmanifold[9, {1, 2, 3}, 4, n + 2],
  PSubmanifold[9, {1, 2, 3}, 5, 3],
  PSubmanifold[9, {2, 3}, 6, n + 1],
  PSubmanifold[9, {2, 3}, 7, 2],
  PSubmanifold[9, {1, 2}, 8, 2],
  PSubmanifold[9, {1, 3}, 9, 2]
};
invalidCodimensionConditions = {
  True,
  False,
  n == 3,
  n != 3,
  n < 3,
  n <= 3,
  n > 0,
  n >= 3,
  0 < n <= 3,
  Element[n, Integers],
  NotElement[n, Integers],
  And[n > 0, n < 5],
  Or[n > 0, n == 3],
  Not[p],
  Xor[n > 0, n == 3],
  Xnor[n > 0, n == 3],
  Nand[n > 0, n == 3],
  Nor[n > 0, n == 3],
  Implies[n > 0, n == 3],
  Equivalent[n > 0, n == 3],
  Exists[k, n == 2 k],
  ForAll[k, n > k],
  Or[And[n > 0, Element[n, Integers]], n == 3]
};
symbolicScalarCodimensions = {
  n,
  n + 1,
  n + 2,
  2 n + 3,
  Subscript[n, 1] + 2,
  f[n] + 3,
  Piecewise[{{n + 2, n > 0}}, 3],
  ConditionalExpression[n + 2, n > 0],
  3 + Boole[n > 0]
};
symbolicSingleJacobian = JacobianOfBlowUp[9, {1, 2, 3}, First[symbolicPFolds]];
symbolicFullJacobian = JacobianFull[9, {1, 2, 3}, symbolicPFolds];
symbolicBlowUpMatrix = BlowUpLiftingMatrix[9, {1, 2, 3}, First[symbolicPFolds]];
symbolicProjectionMatrix = ProjectionLiftingMatrix[
  9,
  {1, 2, 3, 5},
  First[symbolicPFolds]
];
symbolicBlowUpMatrices = MultiBlowUpLiftingMatrixList[
  9,
  {1, 2, 3},
  symbolicPFolds
];
symbolicComposedBlowUpMatrix = MultiBlowUpLiftingMatrix[
  9,
  {1, 2, 3},
  symbolicPFolds
];
missingCodimensionJacobian = Quiet[
  JacobianOfBlowUp[9, {1, 2, 3}, PSubmanifold[9, {1, 2, 3}, 4]],
  {JacobianOfBlowUp::metadata}
];
permLm = PermutationToLiftingMatrix[Cycles[{{1, 3, 4}}], {1, 3, 4}, 5];
permLm2 = PermutationToLiftingMatrix[Cycles[{{1, 4, 3}}], {1, 3, 4}, 5];
permProduct = permLm . permLm2;
permExpected = Normal[PermutationMatrix[Cycles[{{1, 3, 4}}], 5]][[{1, 3, 4}, {1, 3, 4}]];
permProductExpected = CollapseLiftingMatrix[permLm].CollapseLiftingMatrix[permLm2];
canonicalMonomial = CreateMonomial[{3 -> c, 1 -> a}, 3];
canonicalFamily = CreateIndexFamily[
  3,
  {3, 1},
  {IndexSet[{Index[c, 0]}], IndexSet[{Index[a, 0]}]}
];
duplicateMonomial = Quiet[
  CreateMonomial[{1 -> a, 1 -> b}, 2],
  {CreateMonomial::faces}
];
duplicateFamily = Quiet[
  CreateIndexFamily[
    2,
    {1, 1},
    {IndexSet[{Index[a, 0]}], IndexSet[{Index[b, 0]}]}
  ],
  {CreateIndexFamily::faces}
];
orderLm1 = LiftingMatrix[
  SparseArray[{{1, 1} -> 10, {1, 2} -> 20}, {1, 2}, Missing[]],
  {1},
  {1, 2},
  1,
  2
];
orderLm2 = LiftingMatrix[
  SparseArray[{{1, 1} -> 3, {2, 1} -> 5}, {2, 1}, Missing[]],
  {2, 1},
  {1},
  2,
  1
];
orderProduct = MultiplyLiftingMatrices[orderLm1, orderLm2];
orderAlpha = CreateMonomial[{1 -> 2, 2 -> 7}, 2];
orderPullback = MonomialPullback[orderAlpha, orderLm2];
orderFamily = CreateIndexFamily[
  2,
  {1, 2},
  {IndexSet[{Index[a, 0]}], IndexSet[{Index[b, 0]}]}
];
orderFamilyPullback = Pullback[orderFamily, orderLm2];
orderFamilyPushforward = Pushforward[orderFamilyPullback, orderLm2];
rawUnsortedMonomial = Monomial[MonomialSparseArray[orderAlpha], {2, 1}, 2];
rawUnsortedFamily = IndexFamily[IndexFamilySparseArray[orderFamily], {2, 1}, 2];
orderFamilyShift = IndexFamilyShift[rawUnsortedFamily, rawUnsortedMonomial];
orderPFolds = LociToSubfolds[5, {{4, {3, 1}}, {2, {3}}}];
orderMultiLm = MultiBlowUpLiftingMatrix[5, {3, 1}, orderPFolds];

conditionalLiftingMatrix[entry_] := LiftingMatrix[
  SparseArray[{
    {2, 2} -> 2, {2, 4} -> 0, {2, 6} -> 0,
    {4, 2} -> 0, {4, 4} -> 1, {4, 6} -> entry
  }, {5, 7}, Missing[]],
  {4, 2}, {6, 2, 4}, 5, 7
];
conditionalMap = conditionalLiftingMatrix[0];
conditionalSource[pairs_] := CreateIndexFamily[
  7, {2, 4, 6}, CreateIndexSet /@ {{{3, 1}}, {{-1, 0}}, pairs}
];
integrableSource = conditionalSource[{{1 + I, 2}, {3, 0}}];
nonintegrableSource = conditionalSource[{{1, 0}, {0, 0}}];
symbolicSource = conditionalSource[{{1, 0}, {conditionalOrder, 0}}];
expectedConditionalTarget = CreateIndexFamily[
  5, {2, 4}, CreateIndexSet /@ {{{3/2, 1}}, {{-1, 0}}}
];
expectedConditionalView = {
  Missing[], IndexSet[{Index[3/2, 1]}], Missing[], IndexSet[{Index[-1, 0]}], Missing[]
};

twoForgottenMap = LiftingMatrix[
  SparseArray[{{2, 2} -> 2, {2, 4} -> 0, {2, 6} -> 0}, {5, 7}, Missing[]],
  {2}, {2, 4, 6}, 5, 7
];
twoForgottenSource[left_, right_] := CreateIndexFamily[
  7, {2, 4, 6}, CreateIndexSet /@ {{{3, 1}}, {{left, 0}}, {{right, 0}}}
];
twoForgottenResult = PushforwardConditional[
  twoForgottenSource[conditionalLeft, conditionalRight], twoForgottenMap,
  Assumptions -> True
];
interiorTargetMap = LiftingMatrix[SparseArray[{}, {5, 7}, Missing[]],
  {}, {2, 4, 6}, 5, 7];
wrongAmbientSource = CreateIndexFamily[
  8, {2, 4, 6}, IndexFamilyValue[integrableSource, #] & /@ {2, 4, 6}
];
wrongFacesSource = CreateIndexFamily[
  7, {2, 4, 7}, IndexFamilyValue[integrableSource, #] & /@ {2, 4, 6}
];
undersizedSource = IndexFamily[
  SparseArray[{2 -> CreateIndexSet[{{1, 0}}]}, {5}, Missing[]], {2, 4, 6}, 7
];
incompleteConditionalMap = LiftingMatrix[
  SparseArray[{{2, 2} -> 2}, {5, 7}, Missing[]], {2}, {2, 4, 6}, 5, 7
];

checks = {
  symbolicIndexSet === IndexSet[{Index[a, 0], Index[b, 1], Index[c, 2]}],
  IndexSetQ[numericIndexSet],
  numericIndexSet === IndexSet[{Index[-3/2, 0], Index[2, 4], Index[5.25, 1]}],
  preservedIndexSet === IndexSet[{Index[a, 0], Index[a, 2], Index[a, 1]}],
  invalidIndexSetPair === $Failed,
  invalidIndexSetOuterShape === $Failed,
  invalidIndexSetLogOrder === $Failed,
  adjointBoundarySpectrum === IndexSet[{
    Index[-z - 1, 0],
    Index[-z - 1, 2],
    Index[-beta - 2, 1],
    Index[1/2, 4]
  }],
  SpecBAdjoint[boundarySpectrum, 0] === adjointBoundarySpectrum,
  realWeightAdjointBoundarySpectrum === IndexSet[{
    Index[-z + 1/2, 0],
    Index[-z + 1/2, 2],
    Index[-beta - 1/2, 1],
    Index[2, 4]
  }],
  complexWeightAdjointBoundarySpectrum === IndexSet[{
    Index[-z + 1 + 2 I, 0],
    Index[-z + 1 + 2 I, 2],
    Index[-beta + 2 I, 1],
    Index[5/2 + 2 I, 4]
  }],
  SpecBAdjoint[IndexSet[{}], 1 + I] === IndexSet[{}],
  SpecBAdjoint[adjointBoundarySpectrum] === boundarySpectrum,
  !IndexSetQ[SpecBAdjoint[boundarySpectrum, delta]],
  IndexSetElements[orderedIndexSet] === {
    Index[-1, 0],
    Index[2, 1],
    Index[3, 0]
  },
  positiveIndexPairs === {{2, 1}, {3, 0}},
  IndexExponent[Index[2, 1]] === 2,
  IndexLogarithmicOrder[Index[2, 1]] === 1,
  MultiorderFromIndexSet[symbolicIndexSet] === {a, b, c},
  MultiorderFromIndexSet[numericIndexSet] === {-3/2, 2, 5.25},
  MultiorderFromIndexSet[preservedIndexSet] === {a},
  MultiorderFromIndexSet[selectionSource] === {2, -1, 3, 4},
  MultiorderFromIndexSet[boundarySpectrum] === {z, beta + 1, -3/2},
  MultiorderFromIndexSet[IndexSet[{}]] === {},
  MultiorderFromIndexSet[CreateIndexSet[{
    {1 + I, 0}, {Infinity, 1}, {-Infinity, 2}, {1 + I, p}
  }]] === {1 + I, Infinity, -Infinity},
  MultiorderFromIndexSet[CreateIndexSet[{
    {(a + 1)^2, 0}, {a^2 + 2 a + 1, 1}
  }]] === {(a + 1)^2, a^2 + 2 a + 1},
  MatchQ[MultiorderFromIndexSet[IndexSet[{Index[a, -1]}]], _MultiorderFromIndexSet],
  IndexSetQ[positiveSet],
  positiveSet === IndexSet[{
    Index[2, 1],
    Index[2, 1],
    Index[3, 0],
    Index[4, 2]
  }],
  logarithmicSet === IndexSet[{
    Index[2, 1],
    Index[2, 1],
    Index[4, 2]
  }],
  limitedPositiveSet === IndexSet[{Index[2, 1], Index[2, 1]}],
  nonTrueSet === IndexSet[{}],
  emptySelection === IndexSet[{}],
  IndexSetQ[emptySelection],
  selectionSource === selectionSourceSnapshot,
  MonomialQ[alpha],
  MonomialQ[reducedAlpha],
  MonomialDefinedFaces[reducedAlpha] === {2},
  MonomialTotalFaces[reducedAlpha] === 3,
  MonomialValue[reducedAlpha, 2] === b,
  invalidReducedAlpha === $Failed,
  IndexFamilyQ[fam],
  ViewIndexFamily[fam] === {
    IndexSet[{Index[a, 0]}],
    IndexSet[{Index[0, 0]}]
  },
  ViewIndexFamily[famRagged] === {
    IndexSet[{Index[a, 0]}],
    IndexSet[{Index[b, 1], Index[c, 2]}]
  },
  MultiorderFamilyFromIndexFamily[fam] === {{a}, {0}},
  MultiorderFamilyFromIndexFamily[famA] === {{a, b}, Missing[], Missing[]},
  MultiorderFamilyFromIndexFamily[famRagged] === {{a}, {b, c}},
  MultiorderFamilyFromIndexFamily[multiorderFamily] === {
    Missing[], {}, Missing[], {2, -1, 3, 4}, Missing[]
  },
  MultiorderFamilyFromIndexFamily[CreateIndexFamily[3, {}, {}]] === {
    Missing[], Missing[], Missing[]
  },
  MultiorderFamilyFromIndexFamily[rawUnsortedFamily] === {{a}, {b}},
  IndexFamilyQ[famSum],
  IndexFamilyDefinedFaces[famSum] === {1, 2},
  IndexFamilyValue[famSum, 1] === IndexSet[{Index[a + c, 2], Index[b + c, 3]}],
  IndexFamilyValue[famSum, 2] === IndexSet[{Index[d, 0]}],
  IndexFamilyValue[famUnion, 1] === IndexSet[{Index[a, 0], Index[b, 1], Index[c, 2]}],
  PSubmanifoldQ[pFold],
  LiftingMatrixQ[lm],
  And @@ (PSubmanifoldQ /@ symbolicPFolds),
  AllTrue[invalidCodimensionConditions, PSubmanifoldQ[PSubmanifold[9, {1, 2, 3}, 4, #]] === False &],
  AllTrue[symbolicScalarCodimensions, PSubmanifoldQ[PSubmanifold[9, {1, 2, 3}, 4, #]] === True &],
  PSubmanifoldQ[PSubmanifold[9, {1, 2, 3}, None, n + 2]],
  PSubmanifoldQ[PSubmanifold[9, {1, 2, 3}, 4, None]],
  !PSubmanifoldQ[PSubmanifold[9, {1, 2, 3}, 4, 2]],
  !PSubmanifoldQ[PSubmanifold[9, {1, 2, 3}, 4, 7/2]],
  !PSubmanifoldQ[PSubmanifold[9, {1, 2, 3}, 4, {n + 2}]],
  !PSubmanifoldQ[PSubmanifold[9, {1, 2, 3}, 4, <|"codim" -> n + 2|>]],
  !PSubmanifoldQ[PSubmanifold[9, {1, 2, 3}, 3, n + 2]],
  !PSubmanifoldQ[PSubmanifold[9, {1, 2, 10}, 4, n + 2]],
  !PSubmanifoldQ[PSubmanifold[9, {1, 1, 3}, 4, n + 2]],
  missingCodimensionJacobian === $Failed,
  MonomialQ[symbolicSingleJacobian],
  MonomialDefinedFaces[symbolicSingleJacobian] === {1, 2, 3, 4},
  (MonomialValue[symbolicSingleJacobian, #] & /@ Range[4]) === {0, 0, 0, n + 1},
  MonomialQ[symbolicFullJacobian],
  MonomialDefinedFaces[symbolicFullJacobian] === Range[9],
  (MonomialValue[symbolicFullJacobian, #] & /@ Range[9]) === {0, 0, 0, n + 1, 2, n, 1, 1, 1},
  LiftingMatrixQ[symbolicBlowUpMatrix],
  LiftingMatrixQ[symbolicProjectionMatrix],
  Length[symbolicBlowUpMatrices] === 6,
  AllTrue[symbolicBlowUpMatrices, LiftingMatrixQ],
  LiftingMatrixQ[symbolicComposedBlowUpMatrix],
  LiftingMatrixTargetFaces[lm] === {1, 2},
  LiftingMatrixSourceFaces[lm] === {1, 2, 3},
  LiftingMatrixTotalTargetFaces[lm] === 3,
  LiftingMatrixTotalSourceFaces[lm] === 3,
  CollapseLiftingMatrix[lm] === {{1, 0, 1}, {0, 1, 1}},
  LiftingMatrixQ[permLm],
  CollapseLiftingMatrix[permLm] === permExpected,
  LiftingMatrixQ[permProduct],
  CollapseLiftingMatrix[permProduct] === permProductExpected,
  MonomialDefinedFaces[canonicalMonomial] === {1, 3},
  IndexFamilyDefinedFaces[canonicalFamily] === {1, 3},
  IndexFamilyValue[canonicalFamily, 1] === IndexSet[{Index[a, 0]}],
  IndexFamilyValue[canonicalFamily, 3] === IndexSet[{Index[c, 0]}],
  duplicateMonomial === $Failed,
  duplicateFamily === $Failed,
  LiftingMatrixQ[orderLm1],
  LiftingMatrixQ[orderLm2],
  LiftingMatrixTargetFaces[orderLm2] === {1, 2},
  CollapseLiftingMatrix[orderProduct] === {{130}},
  MonomialValue[orderPullback, 1] === 41,
  IndexFamilyQ[orderFamilyPullback],
  IndexFamilyDefinedFaces[orderFamilyPullback] === {1},
  IndexFamilyQ[orderFamilyPushforward],
  IndexFamilyDefinedFaces[orderFamilyPushforward] === {1, 2},
  PushforwardIntegrabilityCondition[integrableSource, conditionalMap] === True,
  PushforwardConditional[integrableSource, conditionalMap] === expectedConditionalTarget,
  ViewIndexFamily[PushforwardConditional[integrableSource, conditionalMap]] ===
    expectedConditionalView,
  PushforwardIntegrabilityCondition[nonintegrableSource, conditionalMap] === False,
  PushforwardConditional[nonintegrableSource, conditionalMap] === Undefined,
  ViewIndexFamily[PushforwardConditional[nonintegrableSource, conditionalMap]] === Undefined,
  PushforwardIntegrabilityCondition[symbolicSource, conditionalMap, Assumptions -> True] ===
    (Re[conditionalOrder] > 0),
  PushforwardConditional[symbolicSource, conditionalMap, Assumptions -> True] ===
    ConditionalExpression[expectedConditionalTarget, Re[conditionalOrder] > 0],
  ViewIndexFamily[PushforwardConditional[symbolicSource, conditionalMap,
    Assumptions -> True]] === ConditionalExpression[expectedConditionalView, Re[conditionalOrder] > 0],
  Assuming[Re[conditionalOrder] > 0,
    PushforwardIntegrabilityCondition[symbolicSource, conditionalMap] === True
  ],
  PushforwardConditional[symbolicSource, conditionalMap,
    Assumptions -> Re[conditionalOrder] > 0] === expectedConditionalTarget,
  Assuming[Re[conditionalOrder] <= 0,
    PushforwardConditional[symbolicSource, conditionalMap] === Undefined
  ],
  Assuming[Re[conditionalOrder] <= 0,
    PushforwardConditional[symbolicSource, conditionalMap, Assumptions -> True] ===
      ConditionalExpression[expectedConditionalTarget, Re[conditionalOrder] > 0]
  ],
  MatchQ[twoForgottenResult, _ConditionalExpression] &&
    First[twoForgottenResult] === CreateIndexFamily[5, {2}, {CreateIndexSet[{{3/2, 1}}]}] &&
    TrueQ[Simplify[Equivalent[
      Last[twoForgottenResult], Re[conditionalLeft] > 0 && Re[conditionalRight] > 0
    ], Assumptions -> True]],
  PushforwardConditional[
    twoForgottenSource[conditionalOrder, -conditionalOrder], twoForgottenMap,
    Assumptions -> True
  ] === Undefined,
  PushforwardConditional[twoForgottenSource[1, 2], interiorTargetMap] ===
    CreateIndexFamily[5, {}, {}],
  PushforwardConditional[nonintegrableSource, interiorTargetMap] === Undefined,
  PushforwardConditional[conditionalSource[{{I, 0}}], conditionalMap] === Undefined,
  PushforwardConditional[conditionalSource[{{1, conditionalLogOrder}}], conditionalMap] ===
    expectedConditionalTarget,
  PushforwardIntegrabilityCondition[conditionalSource[{}], conditionalMap] === True,
  PushforwardIntegrabilityCondition[nonintegrableSource, conditionalLiftingMatrix[1]] === True,
  Quiet[
    PushforwardIntegrabilityCondition[integrableSource, conditionalLiftingMatrix[-1]],
    {PushforwardIntegrabilityCondition::coeffs}
  ] === $Failed,
  Quiet[PushforwardConditional[integrableSource, conditionalLiftingMatrix[1/2]],
    {PushforwardIntegrabilityCondition::coeffs}] === $Failed,
  Quiet[PushforwardConditional[wrongAmbientSource, conditionalMap],
    {Pushforward::geometry}] === $Failed,
  Quiet[PushforwardConditional[wrongFacesSource, conditionalMap],
    {Pushforward::geometry}] === $Failed,
  Quiet[PushforwardConditional[Null, conditionalMap],
    {PushforwardIntegrabilityCondition::args}] === $Failed,
  Check[
    Quiet[PushforwardConditional[undersizedSource, conditionalMap],
      {PushforwardIntegrabilityCondition::args}],
    unexpectedMessage
  ] === $Failed,
  Quiet[PushforwardConditional[integrableSource, incompleteConditionalMap],
    {PushforwardIntegrabilityCondition::args}] === $Failed,
  MonomialQ[rawUnsortedMonomial],
  MonomialDefinedFaces[rawUnsortedMonomial] === {1, 2},
  IndexFamilyQ[rawUnsortedFamily],
  IndexFamilyDefinedFaces[rawUnsortedFamily] === {1, 2},
  IndexFamilyQ[orderFamilyShift],
  LiftingMatrixTargetFaces[orderMultiLm] === {1, 3},
  LiftingMatrixSourceFaces[orderMultiLm] === {1, 2, 3, 4}
};

If[And @@ checks,
  Print["ManifoldsWithCorners smoke test passed: ", Length[checks], " passed, 0 failed."];
  Exit[0],
  Print["ManifoldsWithCorners smoke test failed: ", Count[checks, True], " passed, ",
    Length[checks] - Count[checks, True], " failed. Checks: ", checks];
  Exit[1]
]
