(* ::Package:: *)

(* ManifoldsWithCorners - A Wolfram paclet for analysis on manifolds with corners.
  Copyright (c) 2026 Andy Yin
  SPDX-License-Identifier: GPL-3.0-or-later

  The public API and internal representations are still stabilizing.
*)

BeginPackage["ManifoldsWithCorners`"];

BlowUpLiftingMatrix::usage = "BlowUpLiftingMatrix[m, activeFaces, pFold] returns the LiftingMatrix for a blow-up with m ambient face labels. The PSubmanifold pFold must specify a new front face and every face in its locus must belong to activeFaces.";
CollapseLiftingMatrix::usage = "CollapseLiftingMatrix[lm] expects lm to be a LiftingMatrix. It returns the dense ordinary matrix block on lm's active target and source faces, dropping inactive ambient rows and columns.";
ConcatenateIndexFamilies::usage = "ConcatenateIndexFamilies[fam1, fam2, ...] expects IndexFamily objects with the same total face count. It combines them by taking the union of their IndexSet data on each defined face.";
CreateIndexFamily::usage = "CreateIndexFamily[m, faces, indexSets] expects m to be the total number of boundary faces, faces to be a list of face labels, and indexSets to be a list of valid IndexSet objects of the same length. The kth entry of indexSets is assigned to faces[[k]].";
CreateIndexSet::usage = "CreateIndexSet[pairs] expects pairs to be a list of two-element {exponent, logarithmicOrder} pairs. It constructs the corresponding Index entries in supplied order and does not invoke SimplifyIndexSet.";
CreateLiftingSequence::usage = "CreateLiftingSequence[arr, m] uses a nonempty vector arr and m ambient target faces. SparseArray input requires background Missing[]. Entry j gives the target of source face j, 0 for no target or Missing[] if undefined. Defined targets run consecutively from 1 to the largest positive label. With no positive labels, none are defined.";
CreateMonomial::usage = "CreateMonomial[rules, totalFaces] expects rules to be a list of face -> exponent rules and totalFaces to be the ambient number of boundary faces. It constructs a Monomial with those explicitly defined face exponents.";
ExtendLiftingSequence::usage = "ExtendLiftingSequence[ls, permSource, permTarget] expects ls to satisfy LiftingSequenceQ and the other arguments to be Cycles permutations of source and target face labels. It extends ls using those permutations.";
ExtendMonomial::usage = "ExtendMonomial[alpha, perm] or ExtendMonomial[alpha, perm, beta] expects alpha and beta to satisfy MonomialQ and perm to be a Cycles permutation of face labels. It extends alpha across permuted faces, using beta as the source of new values in the three-argument form.";
ExtendedUnion::usage = "ExtendedUnion[set1, set2, ...] expects each argument to be an IndexSet. It computes Melrose's extended union.";
IdentityLiftingMatrix::usage = "IdentityLiftingMatrix[m] returns the identity LiftingMatrix on all m faces.\nIdentityLiftingMatrix[m, activeFaces] returns the identity on the specified faces, with m ambient faces on both the source and target. Entries outside the active block are Missing[].";
Index::usage = "Index[z, p] represents one polyhomogeneous index. The first argument z is the exponent, and the second argument p is the logarithmic order; integer logarithmic orders must be nonnegative.";
IndexAdd::usage = "IndexAdd[idx1, idx2] expects two Index objects and returns their sum, adding both exponents and logarithmic orders.";
IndexCorrectionBDensity::usage = "IndexCorrectionBDensity[totalFaces, activeFaces] expects a total face count and a list of active face labels. It returns the Monomial with exponent 1 on each active face.";
IndexCorrectionBDensityNegative::usage = "IndexCorrectionBDensityNegative[totalFaces, activeFaces] expects a total face count and a list of active face labels. It returns the Monomial with exponent -1 on each active face.";
IndexExponent::usage = "IndexExponent[idx] expects idx to be an Index. It returns the exponent stored in idx.";
IndexFamily::usage = "IndexFamily[arr, definedFaces, totalFaces] represents an assignment of IndexSet data to boundary faces. The sparse array arr stores the IndexSet at each defined face, definedFaces is a set of faces where such data is present, and totalFaces is the ambient number of boundary faces.";
IndexFamilyAdd::usage = "IndexFamilyAdd[fam1, fam2, ...] expects IndexFamily objects with the same total face count. It adds them facewise by taking the pairwise sum of the IndexSet data on each defined face.";
IndexFamilyGeneric::usage = "IndexFamilyGeneric[m, definedFaces, z, p] expects m to be the total face count, definedFaces to be face labels, and z and p to be symbols. It constructs a symbolic IndexFamily with entries Index[Subscript[z, i], Subscript[p, i]] on the given faces.";
IndexFamilyDefinedFaces::usage = "IndexFamilyDefinedFaces[fam] expects fam to be an IndexFamily. It returns the sorted face set where IndexSet data is explicitly defined.";
IndexFamilyQ::usage = "IndexFamilyQ[expr] returns True if expr is a valid IndexFamily object.";
IndexFamilyShift::usage = "IndexFamilyShift[fam, mon1, mon2, ...] expects fam to satisfy IndexFamilyQ and each monomial argument to satisfy MonomialQ with matching face data. It shifts fam by adding Monomial exponent data facewise.";
IndexFamilySparseArray::usage = "IndexFamilySparseArray[fam] expects fam to be an IndexFamily. It returns the underlying ambient SparseArray.";
IndexFamilyTotalFaces::usage = "IndexFamilyTotalFaces[fam] expects fam to be an IndexFamily. It returns the ambient number of boundary faces.";
IndexFamilyValue::usage = "IndexFamilyValue[fam, face] expects fam to be an IndexFamily and face to be an in-range face label. It returns the IndexSet stored at face, or Missing[] if no IndexSet is explicitly defined there.";
IndexLogarithmicOrder::usage = "IndexLogarithmicOrder[idx] expects idx to be an Index. It returns the logarithmic order stored in idx.";
IndexMult::usage = "IndexMult[c, idx] expects idx to be an Index. It multiplies the exponent part by c, leaving the logarithmic order unchanged.";
IndexQ::usage = "IndexQ[expr] returns True if expr is a valid Index object.";
IndexSet::usage = "IndexSet[{idx1, idx2, ...}] represents a finite set of polyhomogeneous indices, where each idx is an Index[z, p] term. Use c set to multiply exponents by c and set/c to divide them by a nonzero c. Use SimplifyIndexSet to merge repeated exponents even when c is 1. Select[set, criterion] and Select[set, criterion, n] return IndexSet objects without simplifying their contents.";
IndexSetElements::usage = "IndexSetElements[set] expects set to be an IndexSet. It returns the list of direct Index elements stored in set, preserving their order.";
IndexSetQ::usage = "IndexSetQ[expr] returns True if expr is a valid IndexSet object.";
IndexSetShift::usage = "IndexSetShift[set, idx] expects set to be an IndexSet and idx to be an Index. It adds idx to every Index in set.";
IndexSetSum::usage = "IndexSetSum[set1, set2, ...] expects IndexSet arguments and computes their pairwise sum.";
IndexSetUnion::usage = "IndexSetUnion[set1, set2] expects two IndexSet objects and returns their simplified union.";
JacobianFull::usage = "JacobianFull[totalFaceCount, activeFaces, pFolds] expects pFolds to be a list of valid PSubmanifold objects describing a blow-up sequence. It computes the cumulative Jacobian Monomial.";
JacobianOfBlowUp::usage = "JacobianOfBlowUp[m, activeFaces, pFold] computes the Jacobian Monomial for a single blow-up. The PSubmanifold pFold must specify nFF and codim and every face in its locus must belong to activeFaces.";
LiftingMatrix::usage = "LiftingMatrix[mat, targetFaces, sourceFaces, totalTargetFaces, totalSourceFaces] represents how target boundary defining functions pull back to source boundary defining functions. Rows are target faces, columns are source faces, and mat[[i, j]] is the exponent of source face j in the pullback of target face i. The face collections are sets of active global row and column labels; their list order has no geometric meaning.";
LiftingMatrixQ::usage = "LiftingMatrixQ[expr] returns True if expr is a valid LiftingMatrix object.";
LiftingMatrixSourceFaces::usage = "LiftingMatrixSourceFaces[lm] expects lm to be a LiftingMatrix. It returns the sorted set of active source-face labels.";
LiftingMatrixSparseArray::usage = "LiftingMatrixSparseArray[lm] expects lm to be a LiftingMatrix. It returns the underlying ambient SparseArray without dropping inactive rows or columns.";
LiftingMatrixTargetFaces::usage = "LiftingMatrixTargetFaces[lm] expects lm to be a LiftingMatrix. It returns the sorted set of active target-face labels.";
LiftingMatrixTotalSourceFaces::usage = "LiftingMatrixTotalSourceFaces[lm] expects lm to be a LiftingMatrix. It returns the ambient number of source boundary faces.";
LiftingMatrixTotalTargetFaces::usage = "LiftingMatrixTotalTargetFaces[lm] expects lm to be a LiftingMatrix. It returns the ambient number of target boundary faces.";
LiftingSequence::usage = "LiftingSequence[totalSourceFaces, totalTargetFaces, definedSourceFaces, definedTargetFaces, liftSeq] represents a sparse map from source faces to target faces. The sparse array liftSeq is indexed by source face; liftSeq[[j]] is a target face label, 0 records no target face, and Missing[] marks source faces outside the defined source list. Use LiftingSequenceToLiftingMatrix to convert this face map into matrix form.";
LiftingSequenceQ::usage = "LiftingSequenceQ[expr] returns True if expr is a valid LiftingSequence object.";
LiftingSequenceToLiftingMatrix::usage = "LiftingSequenceToLiftingMatrix[ls] expects ls to satisfy LiftingSequenceQ. It converts the sparse source-to-target face map in ls into the corresponding LiftingMatrix.";
LociToSubfolds::usage = "LociToSubfolds[nFaces, listLoci] expects nFaces to be a positive integer and listLoci to be a list of pairs {nFF, L}, where nFF is a face label and L is a list of face labels. It converts each pair into a PSubmanifold with codimension Length[L].";
Monomial::usage = "Monomial[arr, definedFaces, totalFaces] represents exponent data for a polyhomogeneous monomial on boundary faces. The sparse array arr stores the exponent at each defined face, definedFaces is the set of faces where exponents are specified, and totalFaces is the ambient number of boundary faces.";
MonomialAdd::usage = "MonomialAdd[alpha, beta] expects two Monomial objects with the same total face count. It adds their explicitly defined face exponents.";
MonomialDefinedFaces::usage = "MonomialDefinedFaces[alpha] expects alpha to be a Monomial. It returns the sorted face set where exponent data is explicitly defined.";
MonomialMax::usage = "MonomialMax[alpha, beta, ...] expects Monomial objects with matching total face count and defined faces. It returns their entrywise maximum.";
MonomialMin::usage = "MonomialMin[alpha, beta, ...] expects Monomial objects with matching total face count and defined faces. It returns their entrywise minimum.";
MonomialPullback::usage = "MonomialPullback[alpha, lm] pulls the Monomial alpha back along the LiftingMatrix lm. The monomial's face data must match the target geometry of lm, and the active matrix entries must be nonnegative real numbers.";
MonomialQ::usage = "MonomialQ[expr] returns True if expr is a valid Monomial object.";
MonomialSparseArray::usage = "MonomialSparseArray[alpha] expects alpha to be a Monomial. It returns the underlying ambient SparseArray.";
MonomialToIndexFamily::usage = "MonomialToIndexFamily[alpha] expects alpha to satisfy MonomialQ. It converts alpha into an IndexFamily by replacing each exponent a with the singleton IndexSet {Index[a, 0]}.";
MonomialTotalFaces::usage = "MonomialTotalFaces[alpha] expects alpha to be a Monomial. It returns the ambient number of boundary faces.";
MonomialValue::usage = "MonomialValue[alpha, face] expects alpha to be a Monomial and face to be an in-range face label. It returns the exponent stored at face, or Missing[] if no exponent is explicitly defined there.";
MultiBlowUpLiftingMatrix::usage = "MultiBlowUpLiftingMatrix[m, activeFaces, pFolds] returns the composed LiftingMatrix for the sequence of blow-ups specified by the PSubmanifold objects in pFolds. An empty sequence gives IdentityLiftingMatrix[m, activeFaces].";
MultiBlowUpLiftingMatrixList::usage = "MultiBlowUpLiftingMatrixList[m, activeFaces, pFolds] expects pFolds to be a list of valid PSubmanifold objects. It returns the individual LiftingMatrix objects for the sequence of blow-ups.";
MultiorderFamilyFromIndexFamily::usage = "MultiorderFamilyFromIndexFamily[fam] expects fam to satisfy IndexFamilyQ. It returns the multiorder family as an ambient face list, applying MultiorderFromIndexSet to each constituent IndexSet and retaining Missing[] at undefined faces.";
MultiorderFromIndexSet::usage = "MultiorderFromIndexSet[set] expects set to satisfy IndexSetQ. It returns the underlying multiorder as a list of the distinct exponents z occurring in Index[z, p], preserving first-occurrence order without simplifying the exponents.";
MultiplyLiftingMatrices::usage = "MultiplyLiftingMatrices[lm1, lm2] expects two LiftingMatrix objects whose source/target geometries match for composition. It returns their composed LiftingMatrix.";
PSubmanifold::usage = "PSubmanifold[totalFaces, listFaces, nFF, codim] represents the boundary-face locus where the faces in listFaces meet inside an ambient space with totalFaces boundary faces. The entry nFF records the new front face associated to a blow-up when present. A concrete codim must be an integer at least Length[listFaces]; a symbolic scalar codim is accepted provisionally and carried through Jacobian calculations.";
PSubmanifoldQ::usage = "PSubmanifoldQ[expr] returns True if expr is a valid PSubmanifold object. Concrete codimensions are checked to be integers at least the number of locus faces; well-formed symbolic scalar codimensions are treated as formal values whose geometric constraints must hold when instantiated.";
PermutationToLiftingMatrix::usage = "PermutationToLiftingMatrix[sigma, activeFaces, totalFaces] expects sigma to be a Cycles permutation whose cycle elements all lie in activeFaces, activeFaces to be a duplicate-free sublist of Range[totalFaces], and totalFaces to be a positive integer. It returns the LiftingMatrix whose active block is the permutation matrix for sigma on activeFaces, using the same convention as PermutationMatrix.";
ProjectionLiftingMatrix::usage = "ProjectionLiftingMatrix[m, activeFaces, pFold] expects pFold to be a valid PSubmanifold. It returns the lifting matrix for projecting away the locus faces of pFold.";
Pullback::usage = "Pullback[fam, lm] pulls an IndexFamily back along a LiftingMatrix with matching target geometry. Each defined face must have a valid IndexSet. Each active matrix entry must be a nonnegative real number.";
Pushforward::usage = "Pushforward[fam, lm] pushes an IndexFamily forward along a LiftingMatrix with matching source geometry. Each defined face must have a valid IndexSet. Each active matrix entry must be a nonnegative real number.";
PushforwardConditional::usage = "PushforwardConditional[fam, lm] pushes forward a b-density IndexFamily subject to the condition returned by PushforwardIntegrabilityCondition. It returns an IndexFamily if the condition holds, Undefined if it fails, or a ConditionalExpression if it remains symbolic. Assumptions defaults to $Assumptions.";
PushforwardIntegrabilityCondition::usage = "PushforwardIntegrabilityCondition[fam, lm] returns the condition that all exponents of the b-density IndexFamily fam have positive real part at source faces with all-zero active columns in lm. Assumptions defaults to $Assumptions.";
ReduceIndexFamily::usage = "ReduceIndexFamily[fam, newDefinedFaces] expects fam to satisfy IndexFamilyQ and newDefinedFaces to be a subset of fam's defined faces. It restricts fam to those faces.";
ReduceIndexFamilySafe::usage = "ReduceIndexFamilySafe[fam, newDefinedFaces] expects the same arguments as ReduceIndexFamily. It also warns when dropped faces contain finite index exponents.";
ReduceMonomial::usage = "ReduceMonomial[alpha, newDefinedFaces] or ReduceMonomial[alpha, newDefinedFaces, newTotalFaces] expects alpha to satisfy MonomialQ and newDefinedFaces to be a subset of alpha's defined faces. It restricts alpha to those faces and uses newTotalFaces as the output total face count in the three-argument form.";
ReduceMonomialSafe::usage = "ReduceMonomialSafe[alpha, newDefinedFaces] or ReduceMonomialSafe[alpha, newDefinedFaces, newTotalFaces] expects the same arguments as ReduceMonomial. It also warns when dropped faces have finite exponent values.";
SimplifyIndexFamily::usage = "SimplifyIndexFamily[fam] expects fam to satisfy IndexFamilyQ. It simplifies the exponents in each IndexSet of fam.";
SimplifyIndexSet::usage = "SimplifyIndexSet[set] expects set to be an IndexSet. It retains the largest logarithmic order for each exponent.";
SimplifyMonomial::usage = "SimplifyMonomial[alpha] expects alpha to satisfy MonomialQ. It applies Simplify to the explicitly defined exponent values.";
SpecBAdjoint::usage = "SpecBAdjoint[specBL, \[Delta]] computes the adjoint of the IndexSet specBL, replacing each Index[z, p] with Index[-z - 1 + 2 \[Delta], p]. SpecBAdjoint[specBL] uses weight 0. The weight must satisfy NumberQ. Weights such as Pi and Sqrt[2] leave the call unevaluated.";
ViewIndexFamily::usage = "ViewIndexFamily[fam] expects fam to satisfy IndexFamilyQ. It returns the ambient face vector as a normal list, retaining each stored IndexSet as one element and Missing[] at undefined faces. ViewIndexFamily[ConditionalExpression[fam, cond]] attaches cond to the resulting list. ViewIndexFamily[Undefined] returns Undefined.";

BlowUpLiftingMatrix::totalFaces = "The total face count `1` does not match the PSubmanifold total face count `2`.";
BlowUpLiftingMatrix::newFace = "The PSubmanifold `1` must specify a new front face.";
BlowUpLiftingMatrix::activeFaces = "activeFaces must be a duplicate-free subset of Range[`1`]. Got `2`.";
BlowUpLiftingMatrix::existingFace = "The new front face `1` is already active.";
BlowUpLiftingMatrix::inactive = "The blow-up center refers to inactive face labels `1`.";
ConcatenateIndexFamilies::totalFaces = "IndexFamilies must have the same totalFaces property to be concatenated. Got `1` and `2`.";
ConcatenateIndexFamilies::invalid = "The resulting IndexFamily failed geometry validation.";
CreateIndexFamily::length = "The faces list and indexSets list must have the same length. Got `1` and `2`.";
CreateIndexFamily::indexSets = "All entries in indexSets must satisfy IndexSetQ.";
CreateIndexFamily::faces = "faces must be a duplicate-free subset of Range[`1`]. Got `2`.";
CreateIndexSet::pairs = "The argument must be a list of two-element {exponent, logarithmicOrder} pairs. Got `1`.";
CreateIndexSet::indices = "Every {exponent, logarithmicOrder} pair must produce an Index that satisfies IndexQ. Invalid pairs: `1`.";
CreateLiftingSequence::positive = "The target face count m must be a positive integer. Got `1`.";
CreateLiftingSequence::rank = "Expected a nonempty one-dimensional list or SparseArray.";
CreateLiftingSequence::background = "The sparse vector must have background Missing[]. Got `1`.";
CreateLiftingSequence::values = "Each source entry must be a nonnegative integer or Missing[].";
CreateLiftingSequence::range = "Target face labels must be less than or equal to `1`.";
ExtendMonomial::totalFaces = "The Monomial arguments must have the same totalFaces property. Got `1` and `2`.";
IdentityLiftingMatrix::totalFaces = "The ambient face count must be a positive integer. Got `1`.";
IdentityLiftingMatrix::activeFaces = "activeFaces must be a duplicate-free subset of Range[`1`]. Got `2`.";
IndexFamilyAdd::totalFaces = "IndexFamilies must have the same totalFaces property to be added. Got `1` and `2`.";
IndexFamilyAdd::invalid = "The resulting IndexFamily failed geometry validation.";
IndexFamilyShift::geometry = "IndexFamily and Monomial must have exactly matching totalFaces and definedFaces.";
JacobianOfBlowUp::totalFaces = "The total face count `1` does not match the PSubmanifold total face count `2`.";
JacobianOfBlowUp::metadata = "The PSubmanifold `1` must have both nFF and codim specified to compute the Jacobian.";
JacobianOfBlowUp::inactive = BlowUpLiftingMatrix::inactive;
LociToSubfolds::loci = "listLoci must be a list of {nFF, L} pairs with valid face indices and nFF not contained in L.";
LociToSubfolds::invalid = "LociToSubfolds produced an invalid PSubmanifold.";
LociToSubfolds::args = "The first argument must be a positive integer and the second argument must be a list.";
CreateMonomial::faces = "Monomial rule keys must be distinct face labels in Range[`1`]. Got `2`.";
MonomialAdd::totalFaces = "Monomials must have the same totalFaces to be summed. Got `1` and `2`.";
MonomialMax::geometry = "Monomials must have identical totalFaces and definedFaces properties to compute their maximum.";
MonomialMin::geometry = "Monomials must have identical totalFaces and definedFaces properties to compute their minimum.";
MonomialPullback::args = "Expected a valid Monomial and LiftingMatrix with consistent sparse-array storage.";
MonomialPullback::geometry = "Monomial geometry must precisely match the target geometry of the LiftingMatrix.";
MonomialPullback::coeffs = "The active lifting-matrix entries must be nonnegative real numbers.";
MultiBlowUpLiftingMatrixList::pfolds = "All entries in the blow-up list must satisfy PSubmanifoldQ.";
MultiBlowUpLiftingMatrixList::newFace = "Each PSubmanifold in a blow-up sequence must specify a new front face.";
MultiBlowUpLiftingMatrixList::step = "Blow-up step `1` failed.";
MultiBlowUpLiftingMatrixList::activeFaces = "activeFaces must be a duplicate-free subset of Range[`1`]. Got `2`.";
MultiplyLiftingMatrices::geometry = "Domain geometry of the first matrix must match codomain geometry of the second matrix.";
PermutationToLiftingMatrix::totalFaces = "totalFaces must be a positive integer. Got `1`.";
PermutationToLiftingMatrix::activeFaces = "activeFaces must be a duplicate-free sublist of Range[`1`]. Got `2`.";
PermutationToLiftingMatrix::cycles = "sigma must be a Cycles object containing disjoint cycles of integer face labels.";
PermutationToLiftingMatrix::support = "All elements in the cycles of sigma must lie in activeFaces. Got elements `1`.";
PermutationToLiftingMatrix::invalid = "PermutationToLiftingMatrix produced an invalid LiftingMatrix.";
ProjectionLiftingMatrix::totalFaces = "The total face count `1` does not match the PSubmanifold total face count `2`.";
ProjectionLiftingMatrix::activeFaces = "activeFaces must be a duplicate-free subset of Range[`1`]. Got `2`.";
Pullback::geometry = "IndexFamily geometry must precisely match the target geometry of the LiftingMatrix.";
Pullback::indexSets = "Missing or invalid IndexSet data at defined face labels `1`.";
Pullback::coeffs = "Expected a lifting matrix with a nonnegative real number at every active target/source pair.";
Pushforward::geometry = "IndexFamily geometry must precisely match the source geometry of the LiftingMatrix.";
Pushforward::indexSets = Pullback::indexSets;
Pushforward::coeffs = "Expected a lifting matrix with a nonnegative real number at every active target/source pair.";
PushforwardIntegrabilityCondition::args = "Expected a valid IndexFamily and LiftingMatrix.";
PushforwardIntegrabilityCondition::coeffs = "The active lifting-matrix entries must be nonnegative integers.";
ReduceIndexFamily::faces = "newDefinedFaces must be a subset of the IndexFamily's definedFaces.";
ReduceIndexFamilySafe::faces = "newDefinedFaces must be a subset of the IndexFamily's definedFaces.";
ReduceIndexFamilySafe::finiteDrop = "Dropped face `1` contains finite index powers `2`. Blowing down this face implies the distribution does not vanish to infinite order here.";
ReduceMonomial::faces = "newDefinedFaces must be a subset of the Monomial's definedFaces.";
ReduceMonomial::totalFaces = "newDefinedFaces must be a sublist of Range[newTotalFaces]. Got newTotalFaces `1` and faces `2`.";
ReduceMonomialSafe::faces = "newDefinedFaces must be a subset of the Monomial's definedFaces.";
ReduceMonomialSafe::finiteDrop = "Dropped face `1` has finite monomial value `2`. Blowing down this face may result in a non-smooth or non-polyhomogeneous distribution.";

Begin["`Private`"];

Clear[scaleExponent,canonicalFaces,validFaceSetQ,sameFaceSetQ,validCodimensionQ,checkActiveLocus];

scaleExponent[c_,z_]:=If[TrueQ[c==0]&&(z===Infinity||z===-Infinity),0,c*z];

canonicalFaces[faces_List]:=Sort[faces];

validFaceSetQ[faces_List,totalFaces_Integer]:=totalFaces>0&&DuplicateFreeQ[faces]&&AllTrue[faces,(IntegerQ[#]&&1<=#<=totalFaces)&];

checkActiveLocus[operation_Symbol, locus_List, activeFaces_List] := With[
  {inactive = Complement[locus, activeFaces]},
  If[inactive === {}, True, Message[operation::inactive, inactive]; False]
];

sameFaceSetQ[faces1_List,faces2_List]:=DuplicateFreeQ[faces1]&&DuplicateFreeQ[faces2]&&canonicalFaces[faces1]===canonicalFaces[faces2];

validCodimensionQ[codim_,minimum_Integer]:=Which[
  codim===None,True,
  IntegerQ[codim],codim>=minimum,
  NumericQ[codim],False,
  (* Inspect only the outer form so scalar-valued Piecewise and Boole remain valid. *)
  MatchQ[Unevaluated[codim],
    _List|_Association|_SparseArray|_Rule|_RuleDelayed|_Missing|_String|
    True|False|Null|Indeterminate|ComplexInfinity|_DirectedInfinity|
    _Equal|_Unequal|_Less|_LessEqual|_Greater|_GreaterEqual|_Inequality|
    _Element|_NotElement|_And|_Or|_Not|_Xor|_Xnor|_Nand|_Nor|
    _Implies|_Equivalent|_Exists|_ForAll
  ],False,
  True,True
];

(* ==========================================*)(*1. Monomial Data Type*)(* ==========================================*)Clear[Monomial,MonomialQ,CreateMonomial,MonomialSparseArray,MonomialDefinedFaces,MonomialTotalFaces,MonomialValue];

(*Validator enforcing totalFaces bounds and sublist check*)
MonomialQ[Monomial[arr_SparseArray,definedFaces_List,totalFaces_Integer]]:=validFaceSetQ[definedFaces,totalFaces];
MonomialQ[_]:=False;

(*Formatting for the notebook*)
Format[Monomial[arr_SparseArray,definedFaces_List,totalFaces_Integer]]:=Module[{displayFaces=Sort[definedFaces]},Panel[Column[{Row[{"Monomial (totalFaces = ",totalFaces,")"}],Row[{"Active Faces: ",displayFaces}],Row[{"Values: ",Normal[arr][[displayFaces]]}]}]]];

MonomialSparseArray[Monomial[arr_SparseArray,definedFaces_List,totalFaces_Integer]]:=arr;

MonomialDefinedFaces[Monomial[arr_SparseArray,definedFaces_List,totalFaces_Integer]]:=canonicalFaces[definedFaces];

MonomialTotalFaces[Monomial[arr_SparseArray,definedFaces_List,totalFaces_Integer]]:=totalFaces;

MonomialValue[alpha_?MonomialQ,face_Integer]/;1<=face<=MonomialTotalFaces[alpha]:=MonomialSparseArray[alpha][[face]];

(*Constructor:Creates a Monomial from a list of rules (e.g.,{1->0,3->2})*)
CreateMonomial[rules_List,totalFaces_Integer]:=Module[{arr,definedFaces},(*Extract the explicitly mentioned keys in the rules*)(*Using First/@handles both 1->val and {1}->val rule syntax gracefully*)definedFaces=Flatten[First/@rules];
If[!validFaceSetQ[definedFaces,totalFaces],Message[CreateMonomial::faces,totalFaces,definedFaces];
Return[$Failed];];
definedFaces=canonicalFaces[definedFaces];
(*Construct the SparseArray.We explicitly pad all unspecified slots with Missing[]*)arr=SparseArray[rules,{totalFaces},Missing[]];
Monomial[arr,definedFaces,totalFaces]];

(* ==========================================*)(*2. Monomial Arithmetic& Density Shifts*)(* ==========================================*)Clear[MonomialAdd,IndexCorrectionBDensity,IndexCorrectionBDensityNegative];

MonomialAdd[Monomial[arr1_,df1_,m1_],Monomial[arr2_,df2_,m2_]]:=Module[{m,newDf,rules,val1,val2},If[m1=!=m2,Message[MonomialAdd::totalFaces,m1,m2];
Return[$Failed];];
m=m1;
newDf=Union[df1,df2];
rules=Table[val1=If[MemberQ[df1,i],arr1[[i]],0];
val2=If[MemberQ[df2,i],arr2[[i]],0];
i->(val1+val2),{i,newDf}];
CreateMonomial[rules,m]];

(*Overload+and*for Monomial*)
Monomial/:Plus[m1_Monomial,m2_Monomial]:=MonomialAdd[m1,m2];
Monomial/:Plus[m1_Monomial,m2_Monomial,rest__]:=Plus[MonomialAdd[m1,m2],rest];

Monomial/:Times[c_,m_Monomial]/;FreeQ[c,Index|IndexSet|IndexFamily|Monomial]:=Module[{arr=m[[1]],df=m[[2]],tf=m[[3]],rules},rules=Table[i->scaleExponent[c,arr[[i]]],{i,df}];
CreateMonomial[rules,tf]];

(*Density Shift Constructors*)
IndexCorrectionBDensity[totalFaces_Integer,activeFaces_List]:=CreateMonomial[Table[i->1,{i,activeFaces}],totalFaces];

IndexCorrectionBDensityNegative[totalFaces_Integer,activeFaces_List]:=CreateMonomial[Table[i->-1,{i,activeFaces}],totalFaces];

(* ==========================================*)(*MonomialMax (Arbitrary Arguments)*)(* ==========================================*)Clear[MonomialMax];

(*2-Argument Form (The Engine)*)
MonomialMax[Monomial[arr1_,df1_,m1_],Monomial[arr2_,df2_,m2_]]:=Module[{rules,faces},If[m1=!=m2||!sameFaceSetQ[df1,df2],Message[MonomialMax::geometry];
Return[$Failed];];
faces=canonicalFaces[df1];
rules=Table[i->Max[arr1[[i]],arr2[[i]]],{i,faces}];
CreateMonomial[rules,m1]];

(*3+Argument Form:Folds the 2-argument form over the sequence*)
MonomialMax[m1_?MonomialQ,m2_?MonomialQ,rest__?MonomialQ]:=Fold[MonomialMax,m1,{m2,rest}];

(*1-Argument Form:Returns the Monomial itself*)
MonomialMax[m1_?MonomialQ]:=m1;

(* ==========================================*)(*MonomialMin (Arbitrary Arguments)*)(* ==========================================*)Clear[MonomialMin];

(*2-Argument Form (The Engine)*)
MonomialMin[Monomial[arr1_,df1_,m1_],Monomial[arr2_,df2_,m2_]]:=Module[{rules,faces},(*1. Enforce identical total capacity and defined faces*)If[m1=!=m2||!sameFaceSetQ[df1,df2],Message[MonomialMin::geometry];
Return[$Failed];];
(*2. Compute the entrywise minimum only for the explicitly defined faces*)faces=canonicalFaces[df1];
rules=Table[i->Min[arr1[[i]],arr2[[i]]],{i,faces}];
(*3. Construct and return the new Monomial*)CreateMonomial[rules,m1]];

(*3+Argument Form:Folds the 2-argument form over the sequence*)
MonomialMin[m1_?MonomialQ,m2_?MonomialQ,rest__?MonomialQ]:=Fold[MonomialMin,m1,{m2,rest}];

(*1-Argument Form:Returns the Monomial itself*)
MonomialMin[m1_?MonomialQ]:=m1;

(* ==========================================*)(*ExtendMonomial*)(* ==========================================*)Clear[ExtendMonomial];

(*2-Argument form:Defaults beta to alpha*)
ExtendMonomial[alpha_?MonomialQ,perm_Cycles]:=ExtendMonomial[alpha,perm,alpha];

(*3-Argument form:Core logic*)
ExtendMonomial[alpha_?MonomialQ,perm_Cycles,beta_?MonomialQ]:=Module[{arr1,df1,m1,arr2,df2,m2,rules3,arr3,df3,mappedIndex},arr1=alpha[[1]];
df1=alpha[[2]];
m1=alpha[[3]];
arr2=beta[[1]];
df2=beta[[2]];
m2=beta[[3]];
(*Enforce totalFaces condition*)If[m1=!=m2,Message[ExtendMonomial::totalFaces,m1,m2];
Return[$Failed];];
(*We will construct the new array via rules,starting with the existing rules of arr1*)rules3=Most[ArrayRules[arr1]];
df3=df1;
(*Iterate over all possible faces 1 to m1*)Do[(*If the face is NOT already defined in alpha (arr1)*)If[!MemberQ[df1,i],(*Calculate where permutation maps this index*)mappedIndex=PermutationReplace[i,perm];
(*If the mapped index is a defined face in beta (arr2)*)If[MemberQ[df2,mappedIndex],(*Set arr3[i]=arr2[mappedIndex] and register the face as defined*)AppendTo[rules3,{i}->arr2[[mappedIndex]]];
df3=Append[df3,i];];];,{i,1,m1}];
(*Ensure df3 remains sorted (optional,but good practice for internal consistency)*)df3=Sort[df3];
(*Reconstruct the sparse array with Missing[] background*)arr3=SparseArray[rules3,{m1},Missing[]];
(*Return the new Monomial*)Monomial[arr3,df3,m1]];

(* ==========================================*)(*ReduceMonomial*)(* ==========================================*)Clear[ReduceMonomial,ReduceMonomialSafe];

(*Standard Version:Blindly reduces the monomial*)
ReduceMonomial[alpha_?MonomialQ,newDefinedFaces_List]:=ReduceMonomial[alpha,newDefinedFaces,alpha[[3]]];
ReduceMonomial[alpha_?MonomialQ,newDefinedFaces_List,newTotalFaces_Integer]:=Module[{arr,oldDefinedFaces,canonicalNewFaces,newRules,newArr},arr=alpha[[1]];
oldDefinedFaces=alpha[[2]];
If[!DuplicateFreeQ[newDefinedFaces]||!AllTrue[newDefinedFaces,MemberQ[oldDefinedFaces,#]&],Message[ReduceMonomial::faces];
Return[$Failed];];
If[newTotalFaces<=0||!AllTrue[newDefinedFaces,(IntegerQ[#]&&1<=#<=newTotalFaces)&],Message[ReduceMonomial::totalFaces,newTotalFaces,newDefinedFaces];
Return[$Failed];];
canonicalNewFaces=canonicalFaces[newDefinedFaces];
newRules=Table[i->arr[[i]],{i,canonicalNewFaces}];
newArr=SparseArray[newRules,{newTotalFaces},Missing[]];
Monomial[newArr,canonicalNewFaces,newTotalFaces]];

(*Safe Version:Prints a warning if a non-Infinity face is dropped*)
ReduceMonomialSafe[alpha_?MonomialQ,newDefinedFaces_List]:=ReduceMonomialSafe[alpha,newDefinedFaces,alpha[[3]]];
ReduceMonomialSafe[alpha_?MonomialQ,newDefinedFaces_List,newTotalFaces_Integer]:=Module[{arr,oldDefinedFaces,droppedFaces,val},arr=alpha[[1]];
oldDefinedFaces=alpha[[2]];
If[!AllTrue[newDefinedFaces,MemberQ[oldDefinedFaces,#]&],Message[ReduceMonomialSafe::faces];
Return[$Failed];];
(*Identify the faces being deleted*)droppedFaces=Complement[oldDefinedFaces,newDefinedFaces];
(*Check if any dropped face has a value other than Infinity or-Infinity*)Do[val=arr[[i]];
If[val=!=Infinity&&val=!=-Infinity,Message[ReduceMonomialSafe::finiteDrop,i,val]];,{i,droppedFaces}];
(*Call the standard reduction logic*)ReduceMonomial[alpha,newDefinedFaces,newTotalFaces]];

(* ==========================================*)(*SimplifyMonomial*)(* ==========================================*)Clear[SimplifyMonomial];

SimplifyMonomial[alpha_?MonomialQ]:=Module[{arr,df,m,rules,simplifiedRules},arr=alpha[[1]];
df=alpha[[2]];
m=alpha[[3]];
(*Extract the explicitly defined rules and apply Simplify to their values*)rules=Most[ArrayRules[arr]];
simplifiedRules=Map[(#[[1]]->Simplify[#[[2]]])&,rules];
(*Reconstruct the sparse array and Monomial*)CreateMonomial[simplifiedRules,m]];

Clear[IndexQ];

(*If p is an integer,it must be>=0. Otherwise (symbols,subscripts),allow it.*)
IndexQ[Index[z_,p_]]:=If[IntegerQ[p],p>=0,True];

IndexQ[_]:=False;

Clear[Index,IndexExponent,IndexLogarithmicOrder,IndexSet,IndexSetQ,IndexSetElements,CreateIndexSet,SimplifyIndexSet];

Format[Index[z_,p_]]:=Row[{"(",z,", ",p,")"}];

IndexExponent[Index[z_,p_]]:=z;

IndexLogarithmicOrder[Index[z_,p_]]:=p;

CreateIndexSet[pairs_]:=Module[{indices,invalidPairs},If[!ListQ[pairs]||!AllTrue[pairs,MatchQ[#,{_,_}]&],Message[CreateIndexSet::pairs,pairs];
Return[$Failed];];
indices=Index@@@pairs;
invalidPairs=Pick[pairs,IndexQ/@indices,False];
If[invalidPairs=!={},Message[CreateIndexSet::indices,invalidPairs];
Return[$Failed];];
(*Construction preserves the caller's entries; simplification is an explicit operation.*)IndexSet[indices]];

IndexSetQ[IndexSet[indices_List]]:=AllTrue[indices,IndexQ];
IndexSetQ[_]:=False;

IndexSetElements[IndexSet[indices_List]]:=indices;

Clear[MultiorderFromIndexSet];

MultiorderFromIndexSet[set_?IndexSetQ]:=DeleteDuplicates[IndexExponent/@IndexSetElements[set]];

(*Selection preserves the stored sequence; simplification remains explicit.*)
IndexSet/:Select[set_IndexSet?IndexSetQ,criterion_]:=IndexSet[Select[IndexSetElements[set],criterion]];

IndexSet/:Select[set_IndexSet?IndexSetQ,criterion_,n_Integer]/;n>=0:=IndexSet[Select[IndexSetElements[set],criterion,n]];

Format[IndexSet[indices_List]]:=Row[{"{",Row[indices,", "],"}"}];

Clear[SpecBAdjoint];

SpecBAdjoint[specBL_?IndexSetQ]:=SpecBAdjoint[specBL,0];

SpecBAdjoint[specBL_?IndexSetQ,\[Delta]_?NumberQ]:=specBL/. Index[z_,p_]:>Index[-z-1+2 \[Delta],p];

(* Keep the highest logarithmic order for each distinct exponent. *)
SimplifyIndexSet[IndexSet[l_List]]:=Module[{grouped},grouped=GatherBy[l,#[[1]]&];
IndexSet[Map[Function[group,Index[group[[1,1]],Max[group[[All,2]]]]],grouped]]];

(* ==========================================*)(*1. IndexFamily Data Type*)(* ==========================================*)Clear[IndexFamily,IndexFamilyQ,IndexFamilySparseArray,IndexFamilyDefinedFaces,IndexFamilyTotalFaces,IndexFamilyValue];

(*Validator enforces bounds based on totalFaces*)
IndexFamilyQ[IndexFamily[arr_SparseArray,definedFaces_List,totalFaces_Integer]]:=validFaceSetQ[definedFaces,totalFaces]&&AllTrue[Map[arr[[#]]&,definedFaces],IndexSetQ];

IndexFamilyQ[_]:=False;

(*Formatting*)
Format[IndexFamily[arr_SparseArray,definedFaces_List,totalFaces_Integer]]:=Panel[Column[{Row[{"IndexFamily (totalFaces = ",totalFaces,")"}],Row[{"Defined Faces: ",Sort[definedFaces]}]}]];

IndexFamilySparseArray[IndexFamily[arr_SparseArray,definedFaces_List,totalFaces_Integer]]:=arr;

IndexFamilyDefinedFaces[IndexFamily[arr_SparseArray,definedFaces_List,totalFaces_Integer]]:=canonicalFaces[definedFaces];

IndexFamilyTotalFaces[IndexFamily[arr_SparseArray,definedFaces_List,totalFaces_Integer]]:=totalFaces;

IndexFamilyValue[fam_?IndexFamilyQ,face_Integer]/;1<=face<=IndexFamilyTotalFaces[fam]:=IndexFamilySparseArray[fam][[face]];

Clear[ViewIndexFamily];

ViewIndexFamily[fam_?IndexFamilyQ]:=Normal[IndexFamilySparseArray[fam]];

ViewIndexFamily[ConditionalExpression[fam_?IndexFamilyQ, cond_]] :=
  ConditionalExpression[ViewIndexFamily[fam], cond];
ViewIndexFamily[Undefined] := Undefined;

Clear[MultiorderFamilyFromIndexFamily];

MultiorderFamilyFromIndexFamily[fam_?IndexFamilyQ]:=Replace[ViewIndexFamily[fam],set_IndexSet:>MultiorderFromIndexSet[set],{1}];

Clear[ReduceIndexFamily];

ReduceIndexFamily[scE_IndexFamily,newDefinedFaces_List]:=Module[{arr,oldDefinedFaces,totalFaces,canonicalNewFaces,newRules,newArr},(*1. Extract the components from the input IndexFamily*)arr=scE[[1]];
oldDefinedFaces=scE[[2]];
totalFaces=scE[[3]];
(*2. Verification check:Ensure newDefinedFaces is a sublist of oldDefinedFaces*)If[!AllTrue[newDefinedFaces,MemberQ[oldDefinedFaces,#]&],Message[ReduceIndexFamily::faces];
Return[$Failed];];
If[!validFaceSetQ[newDefinedFaces,totalFaces],Message[ReduceIndexFamily::faces];
Return[$Failed];];
canonicalNewFaces=canonicalFaces[newDefinedFaces];
(*3. Collect the entries for the preserved faces*)newRules=Table[i->arr[[i]],{i,newDefinedFaces}];
(*4. Reconstruct the new underlying 1D array initialized with Missing[]*)newArr=SparseArray[newRules,{totalFaces},Missing[]];
(*5. Return the newly bounded IndexFamily object*)IndexFamily[newArr,canonicalNewFaces,totalFaces]];

(* ==========================================*)(*ReduceIndexFamilySafe*)(* ==========================================*)Clear[ReduceIndexFamilySafe];

ReduceIndexFamilySafe[scE_?IndexFamilyQ,newDefinedFaces_List]:=Module[{arr,oldDefinedFaces,totalFaces,droppedFaces,droppedSet,finiteIndices},arr=scE[[1]];
oldDefinedFaces=scE[[2]];
totalFaces=scE[[3]];
If[!AllTrue[newDefinedFaces,MemberQ[oldDefinedFaces,#]&],Message[ReduceIndexFamilySafe::faces];
Return[$Failed];];
(*Identify the faces being deleted*)droppedFaces=Complement[oldDefinedFaces,newDefinedFaces];
(*Check if any dropped face contains an index with a finite'z'*)Do[droppedSet=arr[[i]];
(*droppedSet is an IndexSet.We extract its list of Index objects:droppedSet[[1]]*)If[droppedSet=!=Missing[]&&Length[droppedSet[[1]]]>0,(*Select indices where z (the first argument of Index) is not Infinity*)finiteIndices=Select[droppedSet[[1]],(#[[1]]=!=Infinity&&#[[1]]=!=-Infinity)&];
If[Length[finiteIndices]>0,Message[ReduceIndexFamilySafe::finiteDrop,i,finiteIndices]];];,{i,droppedFaces}];
(*Call the previously defined standard reduction logic*)ReduceIndexFamily[scE,newDefinedFaces]];

(* ==========================================*)(*SimplifyIndexFamily*)(* ==========================================*)Clear[SimplifyIndexFamily];

SimplifyIndexFamily[scE_?IndexFamilyQ]:=Module[{arr,df,tf,simplifiedRules},arr=scE[[1]];
df=canonicalFaces[scE[[2]]];
tf=scE[[3]];
(*Map over defined faces*)simplifiedRules=Table[i->SimplifyIndexSet[IndexSet[Map[Index[Simplify[#[[1]]],#[[2]]]&,arr[[i,1]] (*Extract the list of Index objects from the IndexSet*)]]],{i,df}];
IndexFamily[SparseArray[simplifiedRules,{tf},Missing[]],df,tf]];

(* ==========================================*)(*Constructors*)(* ==========================================*)Clear[IndexFamilyGeneric,CreateIndexFamily];

IndexFamilyGeneric[m_Integer,definedFaces_List,z_Symbol,p_Symbol]:=CreateIndexFamily[m,definedFaces,Table[IndexSet[{Index[Subscript[z,i],Subscript[p,i]]}],{i,definedFaces}]];

CreateIndexFamily[m_Integer,faces_List,indexSets_List]:=Module[{rules,arr,canonicalDefinedFaces},If[Length[faces]!=Length[indexSets],Message[CreateIndexFamily::length,Length[faces],Length[indexSets]];
Return[$Failed]];
If[!AllTrue[indexSets,IndexSetQ],Message[CreateIndexFamily::indexSets];
Return[$Failed]];
If[!validFaceSetQ[faces,m],Message[CreateIndexFamily::faces,m,faces];
Return[$Failed]];
rules=Thread[faces->indexSets];
arr=SparseArray[rules,{m},Missing[]];
canonicalDefinedFaces=canonicalFaces[faces];
IndexFamily[arr,canonicalDefinedFaces,m]];

(* ==========================================*)(*Monomial to IndexFamily Conversion*)(* ==========================================*)Clear[MonomialToIndexFamily];

MonomialToIndexFamily[alpha_?MonomialQ]:=Module[{arr,df,tf,newRules},(*1. Extract the properties of the Monomial*)arr=alpha[[1]];
df=canonicalFaces[alpha[[2]]];
tf=alpha[[3]];
(*2. Map each defined entry a_i to an IndexSet containing (a_i,0)*)newRules=Table[i->IndexSet[{Index[arr[[i]],0]}],{i,df}];
(*3. Construct the new SparseArray with Missing[] background*)(*4. Wrap and return as an IndexFamily*)IndexFamily[SparseArray[newRules,{tf},Missing[]],df,tf]];

(* ==========================================*)(*IndexSetUnion*)(* ==========================================*)Clear[IndexSetUnion];

IndexSetUnion[IndexSet[l1_List],IndexSet[l2_List]]:=SimplifyIndexSet[IndexSet[Union[l1,l2]]];

(* ==========================================*)(*2. Extended Union (Melrose)*)(* ==========================================*)Clear[binaryExtendedUnion,ExtendedUnion];

(*Merges E U F U {(z,p1+p2+1)} if z appears in both sets*)
binaryExtendedUnion[IndexSet[l1_List],IndexSet[l2_List]]:=Module[{u,extra},u=Union[l1,l2];
extra=Flatten[Table[If[i1[[1]]===i2[[1]],{Index[i1[[1]],i1[[2]]+i2[[2]]+1]},{}],{i1,l1},{i2,l2}]];
SimplifyIndexSet[IndexSet[Join[u,extra]]]];

(*Accepts any number of IndexSets via folding*)
ExtendedUnion[sets___IndexSet]:=Module[{list={sets}},If[Length[list]==0,Return[IndexSet[{}]]];
If[Length[list]==1,Return[First[list]]];
Fold[binaryExtendedUnion,First[list],Rest[list]]];

(* ==========================================*)(*1. Index and IndexSet Arithmetic*)(* ==========================================*)Clear[IndexAdd,IndexMult,binaryIndexSetAdd,IndexSetSum];

(*Base operations for Index*)
IndexAdd[Index[z1_,p1_],Index[z2_,p2_]]:=Index[z1+z2,p1+p2];
IndexMult[c_,Index[z_,p_]]:=Index[scaleExponent[c,z],p];

(*Overload+and*for Index*)
Index/:Plus[i1_Index,i2_Index]:=IndexAdd[i1,i2];
Index/:Plus[i1_Index,i2_Index,rest__]:=Plus[IndexAdd[i1,i2],rest];
Index/:Times[c_,idx_Index]/;FreeQ[c,Index|IndexSet|IndexFamily|Monomial]:=IndexMult[c,idx];

(*Base operations for IndexSet*)
binaryIndexSetAdd[IndexSet[l1_List],IndexSet[l2_List]]:=Module[{pairs},If[Length[l1]==0||Length[l2]==0,Return[IndexSet[{}]]];
pairs=Flatten[Table[l1[[i]]+l2[[j]],{i,Length[l1]},{j,Length[l2]}],1];
SimplifyIndexSet[IndexSet[pairs]]];

IndexSetSum[sets___IndexSet]:=Module[{list={sets}},If[Length[list]==0,Return[IndexSet[{Index[0,0]}]]];
If[Length[list]==1,Return[First[list]]];
Fold[binaryIndexSetAdd,First[list],Rest[list]]];

(*Overload+and*for IndexSet*)
IndexSet/:Plus[e1_IndexSet,e2_IndexSet]:=binaryIndexSetAdd[e1,e2];

(*IndexSet+Index (zp)*)
IndexSet/:Plus[e_IndexSet,zp_Index]:=SimplifyIndexSet[IndexSet[Map[#+zp&,e[[1]]]]];

(*IndexSet+Complex Number (z)*)
IndexSet/:Plus[e_IndexSet,z_]/;FreeQ[z,Index|IndexSet|IndexFamily|Monomial]:=e+Index[z,0];

(*Arbitrary Chaining for IndexSet+...+...*)
IndexSet/:Plus[e_IndexSet,x_,rest__]/;(Head[x]===Index||Head[x]===IndexSet||FreeQ[x,Index|IndexSet|IndexFamily|Monomial]):=Plus[Plus[e,x],rest];

(* Maps must simplify even at unit coefficients, where Times can skip the upvalue. *)
Clear[scaleIndexSet];
scaleIndexSet[c_, IndexSet[indices_List]] :=
  SimplifyIndexSet[IndexSet[IndexMult[c, #] & /@ indices]];

IndexSet /: Times[c_, set_IndexSet] /; FreeQ[c, Index | IndexSet | IndexFamily | Monomial] :=
  scaleIndexSet[c, set];

(* Shift each index by the same exponent and logarithmic order. *)
IndexSetShift[e_IndexSet,zp_Index]:=e+zp;

(*IndexFamily arithmetic*)
Clear[IndexFamilyAdd,IndexFamilyShift,indexFamilyAddIndex,indexFamilyAddMonomial];

IndexFamilyAdd[scE1_?IndexFamilyQ,scE2_?IndexFamilyQ]:=Module[{arr1,df1,tf1,arr2,df2,tf2,tf,newDf,zeroSet,rules,result},arr1=scE1[[1]];
df1=scE1[[2]];
tf1=scE1[[3]];
arr2=scE2[[1]];
df2=scE2[[2]];
tf2=scE2[[3]];
If[tf1=!=tf2,Message[IndexFamilyAdd::totalFaces,tf1,tf2];
Return[$Failed];];
tf=tf1;
newDf=Union[df1,df2];
zeroSet=IndexSet[{Index[0,0]}];
rules=Table[i->(If[MemberQ[df1,i]&&arr1[[i]]=!=Missing[],arr1[[i]],zeroSet]+If[MemberQ[df2,i]&&arr2[[i]]=!=Missing[],arr2[[i]],zeroSet]),{i,newDf}];
result=IndexFamily[SparseArray[rules,{tf},Missing[]],newDf,tf];
If[IndexFamilyQ[result],Return[result],Message[IndexFamilyAdd::invalid];
Return[$Failed];]];

IndexFamilyAdd[scE1_?IndexFamilyQ,scE2_?IndexFamilyQ,rest__?IndexFamilyQ]:=Fold[IndexFamilyAdd,scE1,{scE2,rest}];

IndexFamilyAdd[scE1_?IndexFamilyQ]:=scE1;

indexFamilyAddIndex[scE_?IndexFamilyQ,zp_Index]:=Module[{arr,df,tf,rules},arr=scE[[1]];
df=canonicalFaces[scE[[2]]];
tf=scE[[3]];
rules=Table[i->IndexSetShift[arr[[i]],zp],{i,df}];
IndexFamily[SparseArray[rules,{tf},Missing[]],df,tf]];

indexFamilyAddMonomial[scE_?IndexFamilyQ,alpha_?MonomialQ]:=Module[{arrE,arrA,df,tf,rules},If[scE[[3]]=!=alpha[[3]]||!sameFaceSetQ[scE[[2]],alpha[[2]]],Message[IndexFamilyShift::geometry];
Return[$Failed];];
arrE=scE[[1]];
arrA=alpha[[1]];
df=canonicalFaces[scE[[2]]];
tf=scE[[3]];
rules=Table[i->(arrE[[i]]+arrA[[i]]),{i,df}];
IndexFamily[SparseArray[rules,{tf},Missing[]],df,tf]];

IndexFamily/:Plus[scE_IndexFamily,zp_Index]:=indexFamilyAddIndex[scE,zp];
IndexFamily/:Plus[zp_Index,scE_IndexFamily]:=indexFamilyAddIndex[scE,zp];
IndexFamily/:Plus[scE_IndexFamily,alpha_Monomial]:=indexFamilyAddMonomial[scE,alpha];
IndexFamily/:Plus[alpha_Monomial,scE_IndexFamily]:=indexFamilyAddMonomial[scE,alpha];
IndexFamily/:Plus[scE1_IndexFamily,scE2_IndexFamily]:=IndexFamilyAdd[scE1,scE2];
IndexFamily/:Plus[f_IndexFamily,x:(_Index|_Monomial|_IndexFamily),rest__]:=Plus[Plus[f,x],rest];
IndexFamily/:Plus[x:(_Index|_Monomial),f_IndexFamily,rest__]:=Plus[Plus[f,x],rest];

IndexFamily /: Times[c_, scE_IndexFamily] /; FreeQ[c, Index | IndexSet | IndexFamily | Monomial] :=
  Module[{arr = scE[[1]], df = canonicalFaces[scE[[2]]], tf = scE[[3]], rules},
    rules = Table[i -> scaleIndexSet[c, arr[[i]]], {i, df}];
    IndexFamily[SparseArray[rules, {tf}, Missing[]], df, tf]
  ];

IndexFamilyShift[scE_?IndexFamilyQ,alpha_?MonomialQ]:=indexFamilyAddMonomial[scE,alpha];
IndexFamilyShift[scE_?IndexFamilyQ,alpha_?MonomialQ,rest__?MonomialQ]:=Fold[IndexFamilyShift,scE,{alpha,rest}];

(* ==========================================*)(*ConcatenateIndexFamilies (Arbitrary Args)*)(* ==========================================*)Clear[ConcatenateIndexFamilies];

(*2-Argument Form (The Engine)*)
ConcatenateIndexFamilies[scE1_?IndexFamilyQ,scE2_?IndexFamilyQ]:=Module[{arr1,df1,tf1,arr2,df2,tf2,tf,newDf,newRules,set1,set2,newArr,result},arr1=scE1[[1]];df1=scE1[[2]];tf1=scE1[[3]];
arr2=scE2[[1]];df2=scE2[[2]];tf2=scE2[[3]];
If[tf1=!=tf2,Message[ConcatenateIndexFamilies::totalFaces,tf1,tf2];
Return[$Failed];];
tf=tf1;
newDf=Union[df1,df2];
newRules=Table[set1=If[MemberQ[df1,i]&&arr1[[i]]=!=Missing[],arr1[[i]],IndexSet[{}]];
set2=If[MemberQ[df2,i]&&arr2[[i]]=!=Missing[],arr2[[i]],IndexSet[{}]];
i->IndexSetUnion[set1,set2],{i,newDf}];
newArr=SparseArray[newRules,{tf},Missing[]];
result=IndexFamily[newArr,newDf,tf];
If[IndexFamilyQ[result],Return[result],Message[ConcatenateIndexFamilies::invalid];
Return[$Failed];]];

(*3+Argument Form:Folds the 2-argument form over the sequence*)
ConcatenateIndexFamilies[scE1_?IndexFamilyQ,scE2_?IndexFamilyQ,rest__?IndexFamilyQ]:=Fold[ConcatenateIndexFamilies,scE1,{scE2,rest}];

(*1-Argument Form:Returns the IndexFamily itself*)
ConcatenateIndexFamilies[scE1_?IndexFamilyQ]:=scE1;

(* ==========================================*)(*1. LiftingMatrix Data Type& Accessors*)(* ==========================================*)Clear[LiftingMatrix,LiftingMatrixQ,CollapseLiftingMatrix,LiftingMatrixSparseArray,LiftingMatrixTargetFaces,LiftingMatrixSourceFaces,LiftingMatrixTotalTargetFaces,LiftingMatrixTotalSourceFaces,PermutationToLiftingMatrix];

(*Validator*)
LiftingMatrixQ[LiftingMatrix[mat_SparseArray,tf_List,sf_List,ttf_Integer,tsf_Integer]]:=validFaceSetQ[tf,ttf]&&validFaceSetQ[sf,tsf]&&(*Dimension check*)Dimensions[mat]==={ttf,tsf}&&mat["Background"]===Missing[]&&(*Ensure exactly the tf x sf block is defined (no missing values,no extra values)*)Sort[mat["NonzeroPositions"]]===Sort[Flatten[Outer[List,tf,sf],1]]&&FreeQ[mat["NonzeroValues"],Missing];

LiftingMatrixQ[_]:=False;

(*Formatting*)
Format[LiftingMatrix[mat_SparseArray,tf_List,sf_List,ttf_Integer,tsf_Integer]]:=Panel[Column[{Row[{"LiftingMatrix (",ttf," \[Times] ",tsf,")"}],Row[{"Target Faces: ",canonicalFaces[tf]}],Row[{"Source Faces: ",canonicalFaces[sf]}]}]];

(*Collapse exactly out of the active block*)
CollapseLiftingMatrix[LiftingMatrix[mat_,tf_,sf_,ttf_,tsf_]]:=Normal[mat][[canonicalFaces[tf],canonicalFaces[sf]]];

LiftingMatrixSparseArray[LiftingMatrix[mat_SparseArray,tf_List,sf_List,ttf_Integer,tsf_Integer]]:=mat;

LiftingMatrixTargetFaces[LiftingMatrix[mat_SparseArray,tf_List,sf_List,ttf_Integer,tsf_Integer]]:=canonicalFaces[tf];

LiftingMatrixSourceFaces[LiftingMatrix[mat_SparseArray,tf_List,sf_List,ttf_Integer,tsf_Integer]]:=canonicalFaces[sf];

LiftingMatrixTotalTargetFaces[LiftingMatrix[mat_SparseArray,tf_List,sf_List,ttf_Integer,tsf_Integer]]:=ttf;

LiftingMatrixTotalSourceFaces[LiftingMatrix[mat_SparseArray,tf_List,sf_List,ttf_Integer,tsf_Integer]]:=tsf;

Clear[IdentityLiftingMatrix];

IdentityLiftingMatrix[m_, activeFaces_:All] := Module[{faces, rules},
  Which[
    !IntegerQ[m] || m <= 0,
      Message[IdentityLiftingMatrix::totalFaces, m]; $Failed,
    activeFaces =!= All && !(ListQ[activeFaces] && validFaceSetQ[activeFaces, m]),
      Message[IdentityLiftingMatrix::activeFaces, m, activeFaces]; $Failed,
    True,
      faces = If[activeFaces === All, Range[m], canonicalFaces[activeFaces]];
      (* Zeros within the active block are distinct from inactive entries. *)
      rules = Flatten[Table[{i, j} -> KroneckerDelta[i, j], {i, faces}, {j, faces}], 1];
      LiftingMatrix[SparseArray[rules, {m, m}, Missing[]], faces, faces, m, m]
  ]
];

PermutationToLiftingMatrix[sigma:Cycles[cycles_List],activeFaces_List,totalFaces_Integer]:=Module[{canonicalActiveFaces,cycleFaces,outsideFaces,validCyclesQ,permMat,rules,result},If[totalFaces<=0,Message[PermutationToLiftingMatrix::totalFaces,totalFaces];
Return[$Failed];];
If[!VectorQ[activeFaces,(IntegerQ[#]&&1<=#<=totalFaces)&]||!DuplicateFreeQ[activeFaces],Message[PermutationToLiftingMatrix::activeFaces,totalFaces,activeFaces];
Return[$Failed];];
canonicalActiveFaces=canonicalFaces[activeFaces];
cycleFaces=Flatten[cycles];
validCyclesQ=AllTrue[cycles,(ListQ[#]&&Length[#]>=1&&VectorQ[#,IntegerQ])&]&&DuplicateFreeQ[cycleFaces];
If[!validCyclesQ,Message[PermutationToLiftingMatrix::cycles];
Return[$Failed];];
outsideFaces=Complement[cycleFaces,activeFaces];
If[outsideFaces =!= {},Message[PermutationToLiftingMatrix::support,outsideFaces];
Return[$Failed];];
permMat=PermutationMatrix[sigma,totalFaces];
rules=Flatten[Table[{i,j}->permMat[[i,j]],{i,canonicalActiveFaces},{j,canonicalActiveFaces}],1];
result=LiftingMatrix[SparseArray[rules,{totalFaces,totalFaces},Missing[]],canonicalActiveFaces,canonicalActiveFaces,totalFaces,totalFaces];
If[LiftingMatrixQ[result],result,Message[PermutationToLiftingMatrix::invalid];
$Failed]];

Clear[MultiplyLiftingMatrices];

MultiplyLiftingMatrices[LiftingMatrix[m1_,tf1_,sf1_,ttf1_,tsf1_],LiftingMatrix[m2_,tf2_,sf2_,ttf2_,tsf2_]]:=Module[{targetFaces,middleFaces,sourceFaces,subMat1,subMat2,subProd,newRules,dim1,dim2,dim3},(*Enforce geometric consistency*)If[!sameFaceSetQ[sf1,tf2]||tsf1=!=ttf2,Message[MultiplyLiftingMatrices::geometry];
Return[$Failed];];
targetFaces=canonicalFaces[tf1];
middleFaces=canonicalFaces[sf1];
sourceFaces=canonicalFaces[sf2];
(*Extract both matrices using the same global face-label order on the shared geometry*)subMat1=Normal[m1][[targetFaces,middleFaces]];
subMat2=Normal[m2][[middleFaces,sourceFaces]];
dim1=Length[targetFaces];
dim2=Length[middleFaces];
dim3=Length[sourceFaces];
(*Safely compute the matrix product,defining 0*Infinity=0*)subProd=Table[Sum[If[subMat1[[i,k]]===0||subMat2[[k,j]]===0,0,subMat1[[i,k]]*subMat2[[k,j]]],{k,1,dim2}],{i,1,dim1},{j,1,dim3}];
(*Map local coordinates of the product back to global N x M indices*)newRules=Flatten[Table[{targetFaces[[i]],sourceFaces[[j]]}->subProd[[i,j]],{i,1,dim1},{j,1,dim3}],1];
LiftingMatrix[SparseArray[newRules,{ttf1,tsf2},Missing[]],targetFaces,sourceFaces,ttf1,tsf2]];

LiftingMatrix/:Dot[lm1_LiftingMatrix,lm2_LiftingMatrix,rest___LiftingMatrix]:=Fold[MultiplyLiftingMatrices,lm1,{lm2,rest}];

(* ==========================================*)(*1. PSubmanifold Data Type*)(* ==========================================*)Clear[PSubmanifold,PSubmanifoldQ,LociToSubfolds];

(*Constructors*)
PSubmanifold[totalFaces_,listFaces_List]:=PSubmanifold[totalFaces,canonicalFaces[listFaces],None,None];
PSubmanifold[totalFaces_,listFaces_List,nFF_]:=PSubmanifold[totalFaces,canonicalFaces[listFaces],nFF,None];

(* Concrete codimensions are validated immediately. Symbolic scalar values are
   carried formally and must satisfy the same geometric constraints when used. *)
PSubmanifoldQ[PSubmanifold[totalFaces_Integer,listFaces_List,nFF_,codim_]]:=validFaceSetQ[listFaces,totalFaces]&&(nFF===None||(IntegerQ[nFF]&&1<=nFF<=totalFaces&&!MemberQ[listFaces,nFF]))&&validCodimensionQ[codim,Length[listFaces]];

PSubmanifoldQ[_]:=False;

(*Formatting*)
Format[PSubmanifold[totalFaces_,listFaces_,nFF_,codim_]]:=Panel[Column[{Row[{"PSubmanifold (totalFaces = ",totalFaces,")"}],Row[{"Faces: ",Sort[listFaces]}],If[nFF=!=None,Row[{"nFF: ",nFF}],Nothing],If[codim=!=None,Row[{"Codim: ",codim}],Nothing]}]];

LociToSubfolds[nFaces_Integer?Positive,listLoci_List]:=Module[{validLocusQ,subfoldList},validLocusQ[{nFF_Integer,L_List}]:=1<=nFF<=nFaces&&validFaceSetQ[L,nFaces]&&!MemberQ[L,nFF];
validLocusQ[_]:=False;
If[!AllTrue[listLoci,validLocusQ],Message[LociToSubfolds::loci];
Return[$Failed];];
subfoldList=Map[PSubmanifold[nFaces,canonicalFaces[#[[2]]],#[[1]],Length[#[[2]]]]&,listLoci];
If[AllTrue[subfoldList,PSubmanifoldQ],subfoldList,Message[LociToSubfolds::invalid];
$Failed]];

LociToSubfolds[_,_]:=(Message[LociToSubfolds::args];
$Failed);

(* ==========================================*)(*3. Blow-Up& Projection Generators*)(* ==========================================*)Clear[BlowUpLiftingMatrix,ProjectionLiftingMatrix];

BlowUpLiftingMatrix[m_Integer, activeFaces_List, pFold_?PSubmanifoldQ] := Module[
  {listFaces = pFold[[2]], nFF = pFold[[3]], targetFaces, sourceFaces, allRules, mat},
  Which[
    pFold[[1]] =!= m,
      Message[BlowUpLiftingMatrix::totalFaces, m, pFold[[1]]]; $Failed,
    !validFaceSetQ[activeFaces, m],
      Message[BlowUpLiftingMatrix::activeFaces, m, activeFaces]; $Failed,
    nFF === None,
      Message[BlowUpLiftingMatrix::newFace, pFold]; $Failed,
    MemberQ[activeFaces, nFF],
      Message[BlowUpLiftingMatrix::existingFace, nFF]; $Failed,
    !checkActiveLocus[BlowUpLiftingMatrix, listFaces, activeFaces],
      $Failed,
    True,
      targetFaces = canonicalFaces[activeFaces];
      sourceFaces = canonicalFaces[Append[activeFaces, nFF]];
      allRules = Flatten[Table[
        {i, j} -> Which[i == j, 1, j == nFF && MemberQ[listFaces, i], 1, True, 0],
        {i, targetFaces}, {j, sourceFaces}
      ], 1];
      mat = SparseArray[allRules, {m, m}, Missing[]];
      LiftingMatrix[mat, targetFaces, sourceFaces, m, m]
  ]
];

ProjectionLiftingMatrix[m_Integer,activeFaces_List,pFold_?PSubmanifoldQ]:=Module[{listFaces,targetFaces,sourceFaces,allRules,mat},If[pFold[[1]]=!=m,Message[ProjectionLiftingMatrix::totalFaces,m,pFold[[1]]];
Return[$Failed]];
If[!validFaceSetQ[activeFaces,m],Message[ProjectionLiftingMatrix::activeFaces,m,activeFaces];
Return[$Failed]];
listFaces=pFold[[2]];
sourceFaces=canonicalFaces[activeFaces];
targetFaces=Complement[sourceFaces,listFaces];
allRules=Flatten[Table[{i,j}->KroneckerDelta[i,j],{i,targetFaces},{j,sourceFaces}],1];
mat=SparseArray[allRules,{m,m},Missing[]];
LiftingMatrix[mat,targetFaces,sourceFaces,m,m]];

(* ==========================================*)(*4. Multi-Step Blow-Ups*)(* ==========================================*)Clear[MultiBlowUpLiftingMatrixList,MultiBlowUpLiftingMatrix];

MultiBlowUpLiftingMatrixList[m_Integer, activeFaces_List, listPFolds_List] := Module[
  {currentFaces = canonicalFaces[activeFaces], center, matrix, failedStep},
  If[!AllTrue[listPFolds, PSubmanifoldQ],
    Message[MultiBlowUpLiftingMatrixList::pfolds];
    Return[$Failed]
  ];
  If[!validFaceSetQ[activeFaces, m],
    Message[MultiBlowUpLiftingMatrixList::activeFaces, m, activeFaces];
    Return[$Failed]
  ];
  Catch[
    Table[
      center = listPFolds[[i]];
      If[center[[3]] === None,
        Message[MultiBlowUpLiftingMatrixList::newFace];
        Throw[$Failed, failedStep]
      ];
      matrix = BlowUpLiftingMatrix[m, currentFaces, center];
      If[matrix === $Failed,
        Message[MultiBlowUpLiftingMatrixList::step, i];
        Throw[$Failed, failedStep]
      ];
      currentFaces = LiftingMatrixSourceFaces[matrix];
      matrix,
      {i, Length[listPFolds]}
    ],
    failedStep
  ]
];

MultiBlowUpLiftingMatrix[m_Integer, activeFaces_List, listPFolds_List] := With[
  {matrices = MultiBlowUpLiftingMatrixList[m, activeFaces, listPFolds]},
  Switch[matrices,
    $Failed, $Failed,
    {}, IdentityLiftingMatrix[m, activeFaces],
    _, Fold[MultiplyLiftingMatrices, matrices]
  ]
];

(* ==========================================*)(*5. Pushforward& Pullback Core*)(* ==========================================*)Clear[MonomialPullback];

nonnegativeLiftingCoefficientsQ[matrix_SparseArray] := AllTrue[
  matrix["NonzeroValues"],
  NumericQ[#] && TrueQ[Im[#] == 0 && Re[#] >= 0] &
];

MonomialPullback[alpha_Monomial, lm_LiftingMatrix] := Module[
  {exponentArray, matrix, targetFaces, sourceFaces, exponents, rules},
  If[!MonomialQ[alpha] || !LiftingMatrixQ[lm],
    Message[MonomialPullback::args];
    Return[$Failed]
  ];

  targetFaces = LiftingMatrixTargetFaces[lm];
  If[MonomialDefinedFaces[alpha] =!= targetFaces ||
     MonomialTotalFaces[alpha] =!= LiftingMatrixTotalTargetFaces[lm],
    Message[MonomialPullback::geometry];
    Return[$Failed]
  ];

  exponentArray = MonomialSparseArray[alpha];
  If[Dimensions[exponentArray] =!= {MonomialTotalFaces[alpha]} ||
     exponentArray["Background"] =!= Missing[] ||
     Sort[Flatten[exponentArray["NonzeroPositions"]]] =!= targetFaces ||
     AnyTrue[exponentArray["NonzeroValues"], MissingQ],
    Message[MonomialPullback::args];
    Return[$Failed]
  ];

  matrix = LiftingMatrixSparseArray[lm];
  If[!nonnegativeLiftingCoefficientsQ[matrix],
    Message[MonomialPullback::coeffs];
    Return[$Failed]
  ];

  sourceFaces = LiftingMatrixSourceFaces[lm];
  exponents = Table[exponentArray[[face]], {face, targetFaces}];
  (* Skip zero factors before multiplication so zero-weighted infinities contribute zero. *)
  rules = Table[
    sourceFace -> Total[MapThread[
      Function[{exponent, coefficient},
        If[exponent === 0 || TrueQ[coefficient == 0], 0, exponent coefficient]
      ],
      {exponents, Table[matrix[[targetFace, sourceFace]], {targetFace, targetFaces}]}
    ]],
    {sourceFace, sourceFaces}
  ];
  CreateMonomial[rules, LiftingMatrixTotalSourceFaces[lm]]
];

(* Check every defined face, including those with only zero coefficients. *)
checkDefinedIndexSets[operation_Symbol, sets_SparseArray, faces_List] := With[
  {invalid = Select[faces, !IndexSetQ[sets[[#]]] &]},
  If[invalid === {}, True, Message[operation::indexSets, invalid]; False]
];

Clear[Pullback];

Pullback[fam_IndexFamily, lm_LiftingMatrix] := Module[
  {targets = LiftingMatrixTargetFaces[lm], sources = LiftingMatrixSourceFaces[lm],
   total = LiftingMatrixTotalSourceFaces[lm], matrix = LiftingMatrixSparseArray[lm],
   sets = IndexFamilySparseArray[fam], terms, rules},
  Which[
    !sameFaceSetQ[IndexFamilyDefinedFaces[fam], targets] ||
      IndexFamilyTotalFaces[fam] =!= LiftingMatrixTotalTargetFaces[lm] ||
      Dimensions[sets] =!= {IndexFamilyTotalFaces[fam]},
      Message[Pullback::geometry]; $Failed,
    !LiftingMatrixQ[lm] || !nonnegativeLiftingCoefficientsQ[matrix],
      Message[Pullback::coeffs]; $Failed,
    !checkDefinedIndexSets[Pullback, sets, targets],
      $Failed,
    True,
      rules = Table[
        terms = Table[
          With[{c = matrix[[i, j]]},
            If[TrueQ[c == 0], Nothing, scaleIndexSet[c, sets[[i]]]]
          ],
          {i, targets}
        ];
        j -> (IndexSetSum @@ terms),
        {j, sources}
      ];
      IndexFamily[SparseArray[rules, {total}, Missing[]], sources, total]
  ]
];

Clear[Pushforward];

Pushforward[fam_IndexFamily, lm_LiftingMatrix] := Module[
  {targets = LiftingMatrixTargetFaces[lm], sources = LiftingMatrixSourceFaces[lm],
   total = LiftingMatrixTotalTargetFaces[lm], matrix = LiftingMatrixSparseArray[lm],
   sets = IndexFamilySparseArray[fam], terms, rules},
  Which[
    !sameFaceSetQ[IndexFamilyDefinedFaces[fam], sources] ||
      IndexFamilyTotalFaces[fam] =!= LiftingMatrixTotalSourceFaces[lm] ||
      Dimensions[sets] =!= {IndexFamilyTotalFaces[fam]},
      Message[Pushforward::geometry]; $Failed,
    !LiftingMatrixQ[lm] || !nonnegativeLiftingCoefficientsQ[matrix],
      Message[Pushforward::coeffs]; $Failed,
    !checkDefinedIndexSets[Pushforward, sets, sources],
      $Failed,
    True,
      rules = Table[
        terms = Table[
          With[{c = matrix[[i, j]]},
            If[TrueQ[c == 0], Nothing, scaleIndexSet[1/c, sets[[j]]]]
          ],
          {j, sources}
        ];
        i -> (ExtendedUnion @@ terms),
        {i, targets}
      ];
      IndexFamily[SparseArray[rules, {total}, Missing[]], targets, total]
  ]
];

Clear[PushforwardConditional, PushforwardIntegrabilityCondition];

Options[PushforwardIntegrabilityCondition] = {Assumptions :> $Assumptions};
Options[PushforwardConditional] = Options[PushforwardIntegrabilityCondition];

PushforwardIntegrabilityCondition[fam_, lm_, OptionsPattern[]] :=
  Module[{indexSets, matrix, sourceFaces, targetFaces, forgottenFaces, exponents},
    indexSets = IndexFamilySparseArray[fam];
    If[!MatchQ[indexSets, _SparseArray] ||
       Dimensions[indexSets] =!= {IndexFamilyTotalFaces[fam]} ||
       !IndexFamilyQ[fam] || !LiftingMatrixQ[lm],
      Message[PushforwardIntegrabilityCondition::args];
      Return[$Failed]
    ];

    sourceFaces = LiftingMatrixSourceFaces[lm];
    If[IndexFamilyDefinedFaces[fam] =!= sourceFaces ||
       IndexFamilyTotalFaces[fam] =!= LiftingMatrixTotalSourceFaces[lm],
      Message[Pushforward::geometry];
      Return[$Failed]
    ];

    matrix = LiftingMatrixSparseArray[lm];
    If[!AllTrue[matrix["NonzeroValues"], IntegerQ[#] && # >= 0 &],
      Message[PushforwardIntegrabilityCondition::coeffs];
      Return[$Failed]
    ];

    targetFaces = LiftingMatrixTargetFaces[lm];
    forgottenFaces = Select[
      sourceFaces,
      Function[j, AllTrue[targetFaces, Function[i, matrix[[i, j]] === 0]]]
    ];
    exponents = Flatten[
      Table[MultiorderFromIndexSet[indexSets[[face]]], {face, forgottenFaces}],
      1
    ];

    Simplify[
      And @@ Map[Function[z, Re[z] > 0], exponents],
      Assumptions -> OptionValue[Assumptions]
    ]
  ];

PushforwardConditional[fam_, lm_, OptionsPattern[]] :=
  Module[{condition},
    condition = PushforwardIntegrabilityCondition[
      fam, lm, Assumptions -> OptionValue[Assumptions]
    ];
    Switch[condition,
      $Failed, $Failed,
      False, Undefined,
      _, ConditionalExpression[Pushforward[fam, lm], condition]
    ]
  ];

(* ==========================================*)(*2. JacobianOfBlowUp*)(* ==========================================*)Clear[JacobianOfBlowUp];

JacobianOfBlowUp[m_Integer, activeFaces_List, pFold_?PSubmanifoldQ] := Module[
  {nFF = pFold[[3]], codim = pFold[[4]], targetFaces, rules},
  Which[
    pFold[[1]] =!= m,
      Message[JacobianOfBlowUp::totalFaces, m, pFold[[1]]]; $Failed,
    nFF === None || codim === None,
      Message[JacobianOfBlowUp::metadata, pFold]; $Failed,
    !checkActiveLocus[JacobianOfBlowUp, pFold[[2]], activeFaces],
      $Failed,
    True,
      targetFaces = canonicalFaces[Append[activeFaces, nFF]];
      rules = Table[face -> If[face == nFF, codim - 1, 0], {face, targetFaces}];
      CreateMonomial[rules, m]
  ]
];

(* ==========================================*)(*JacobianFull*)(* ==========================================*)Clear[JacobianFull];

JacobianFull[m_Integer, activeFaces_List, pFolds_List] := Module[
  {matrices, jacobian, matrix, stepJacobian, lifted, failedStep},
  matrices = MultiBlowUpLiftingMatrixList[m, activeFaces, pFolds];
  If[matrices === $Failed, Return[$Failed]];
  jacobian = CreateMonomial[Table[face -> 0, {face, activeFaces}], m];
  Catch[
    Do[
      matrix = matrices[[i]];
      stepJacobian = JacobianOfBlowUp[m, LiftingMatrixTargetFaces[matrix], pFolds[[i]]];
      If[stepJacobian === $Failed, Throw[$Failed, failedStep]];
      lifted = MonomialPullback[jacobian, matrix];
      If[lifted === $Failed, Throw[$Failed, failedStep]];
      jacobian = MonomialAdd[lifted, stepJacobian],
      {i, Length[matrices]}
    ];
    jacobian,
    failedStep
  ]
];

(* ==========================================*)(*2. LiftingSequence Data Type& Constructor*)(* ==========================================*)Clear[LiftingSequence,LiftingSequenceQ,CreateLiftingSequence];

LiftingSequenceQ[LiftingSequence[tsf_Integer,ttf_Integer,dsf_List,dtf_List,liftSeq_SparseArray]]:=validFaceSetQ[dsf,tsf]&&validFaceSetQ[dtf,ttf]&&Dimensions[liftSeq]==={tsf}&&liftSeq["Background"]===Missing[]&&(*Defined entries match dsf exactly*)Sort[Flatten[liftSeq["NonzeroPositions"]]]===canonicalFaces[dsf]&&(*Values must be 0 or exist in dtf*)AllTrue[liftSeq["NonzeroValues"],(#===0||MemberQ[dtf,#])&];

LiftingSequenceQ[_]:=False;

Format[LiftingSequence[tsf_,ttf_,dsf_,dtf_,liftSeq_]]:=Panel[Column[{Row[{"LiftingSequence (Source: ",tsf,", Target: ",ttf,")"}],Row[{"Defined Source Faces: ",Sort[dsf]}],Row[{"Defined Target Faces: ",Sort[dtf]}]}]];

(* ==========================================*)(*CreateLiftingSequence Constructor*)(* ==========================================*)Clear[CreateLiftingSequence];

CreateLiftingSequence[arr_, m_] := Module[{sparse = Head[arr] === SparseArray, values, seq, sources},
  Which[
    !IntegerQ[m] || m <= 0,
      Message[CreateLiftingSequence::positive, m]; $Failed,
    !(ListQ[arr] || sparse) || ArrayDepth[arr] =!= 1 || Length[arr] == 0,
      Message[CreateLiftingSequence::rank]; $Failed,
    sparse && arr["Background"] =!= Missing[],
      Message[CreateLiftingSequence::background, arr["Background"]]; $Failed,
    True,
      (* A zero is a defined source entry. Only Missing[] is absent. *)
      values = If[sparse, arr["NonzeroValues"], DeleteCases[arr, Missing[]]];
      Which[
        !AllTrue[values, IntegerQ[#] && # >= 0 &],
          Message[CreateLiftingSequence::values]; $Failed,
        AnyTrue[values, # > m &],
          Message[CreateLiftingSequence::range, m]; $Failed,
        True,
          seq = If[sparse, arr, SparseArray[arr, Automatic, Missing[]]];
          sources = canonicalFaces[Flatten[seq["NonzeroPositions"]]];
          LiftingSequence[Length[arr], m, sources, Range[Max[0, values]], seq]
      ]
  ]
];

(* ==========================================*)(*3. ExtendLiftingSequence*)(* ==========================================*)Clear[ExtendLiftingSequence];

ExtendLiftingSequence[ls_?LiftingSequenceQ,permSource_Cycles,permTarget_Cycles]:=Module[{tsf,ttf,dsf,dtf,oldSeq,newDsf,newDtf,newRules,newSeq,preImage,aVal,bVal},tsf=ls[[1]];
ttf=ls[[2]];
dsf=canonicalFaces[ls[[3]]];
dtf=canonicalFaces[ls[[4]]];
oldSeq=ls[[5]];
(*Augment the active faces with their permuted images*)newDsf=Union[dsf,Map[PermutationReplace[#,permSource]&,dsf]];
newDtf=Union[dtf,Map[PermutationReplace[#,permTarget]&,dtf]];
newRules={};
Do[(*If i was already in the original source faces,keep it identical*)If[MemberQ[dsf,i],AppendTo[newRules,i->oldSeq[[i]]];,(*Otherwise,calculate its preimage under permSource*)preImage=PermutationReplace[i,InversePermutation[permSource]];
(*If the preimage was defined in the old sequence,compute b_i*)If[MemberQ[dsf,preImage],aVal=oldSeq[[preImage]];
If[aVal===0,bVal=0; (*Assume permTarget[0]=0*),bVal=PermutationReplace[aVal,permTarget];];
AppendTo[newRules,i->bVal];];];,{i,newDsf}];
newSeq=SparseArray[newRules,{tsf},Missing[]];
LiftingSequence[tsf,ttf,newDsf,newDtf,newSeq]];

(* ==========================================*)(*4. LiftingSequenceToLiftingMatrix*)(* ==========================================*)Clear[LiftingSequenceToLiftingMatrix];

LiftingSequenceToLiftingMatrix[ls_?LiftingSequenceQ]:=Module[{tsf,ttf,dsf,dtf,seq,rules,val},tsf=ls[[1]];
ttf=ls[[2]];
dsf=canonicalFaces[ls[[3]]];
dtf=canonicalFaces[ls[[4]]];
seq=ls[[5]];
rules={};
(*Generate Kronecker delta mappings for exactly the defined block*)Do[val=seq[[j]];
Do[AppendTo[rules,{i,j}->KroneckerDelta[i,val]];,{i,dtf}];,{j,dsf}];
LiftingMatrix[SparseArray[rules,{ttf,tsf},Missing[]],dtf,dsf,ttf,tsf]];

End[];

EndPackage[];
