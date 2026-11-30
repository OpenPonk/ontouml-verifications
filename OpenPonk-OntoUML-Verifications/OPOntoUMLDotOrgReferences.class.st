"
Provides utility methods to resolve and fetch reference URLs and definitions for OntoUML stereotypes and anti-patterns directly from OntoUML.org documentation.
"
Class {
	#name : 'OPOntoUMLDotOrgReferences',
	#superclass : 'Object',
	#traits : 'TProfileGatherer',
	#classTraits : 'TProfileGatherer classTrait',
	#category : 'OpenPonk-OntoUML-Verifications-DocumentationReferences',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'DocumentationReferences'
}

{ #category : 'constants' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceFor: aOntoUMLObject [
	(self getStereotype:  aOntoUMLObject) ifNil: [ ^ '' ] 
	ifNotNil: [ ^ self perform: ('getDefinitionReferenceFor' ,  (self getStereotype:  aOntoUMLObject) umlClassName) asSymbol]
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForAllowedSubtypes [
	^ '' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForAllowedSupertypes [
	^ '' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForBinOver [
	"I return documentation reference for: BinOver"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/BinOver/index.html' .
]

{ #category : 'constants - class' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForCategory [
	"I return documentation reference for: Category"

	^ 'https://ontouml.readthedocs.io/en/latest/classes/nonsortals/category/index.html' .
]

{ #category : 'constants - relationship' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForCharacterization [
	"I return documentation reference for: Characterization"

	^ 'https://ontouml.readthedocs.io/en/latest/relationships/characterization/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForCharacterized [
	^ '' .
]

{ #category : 'constants' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForClass: aValidationRuleClass [

	| selector |
	selector := ('getDefinitionReferenceFor' , aValidationRuleClass abbreviation) asSymbol.
	(self class canUnderstand: selector) ifFalse: [ ^ '' ].
	^ self perform: selector
]

{ #category : 'constants - class' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForCollective [
	"I return documentation reference for: Collective"

	^ 'https://ontouml.readthedocs.io/en/latest/classes/sortals/collective/index.html' .
]

{ #category : 'constants - relationship' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForComponentOf [
	"I return documentation reference for: ComponentOf"

	^ 'https://ontouml.readthedocs.io/en/latest/relationships/aggregations/componentOf/index.html' .
]

{ #category : 'constants - relationship' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForContainment [
	"I return documentation reference for: Containment"

	^ 'https://ontouml.readthedocs.io/en/latest/relationships/aggregations/containment/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForDecInt [
	"I return documentation reference for: DecInt"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/DecInt/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForDepPhase [
	"I return documentation reference for: DepPhase"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/DepPhase/index.html' .
]

{ #category : 'constants - relationship' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForDerivation [
	"I return documentation reference for: Derivation"

	^ 'https://ontouml.readthedocs.io/en/latest/relationships/derivation/index.html' .
]

{ #category : 'constants - relationship' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForDomainFormal [
	"Return documentation reference for DomainFormal (mapped from OntoUML Formal)."

	^ self getDefinitionReferenceForFormal
]

{ #category : 'constants - relationship' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForFormal [
	"I return documentation reference for: Formal"

	^ 'https://ontouml.readthedocs.io/en/latest/relationships/formal/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForFreeRole [
	"I return documentation reference for: FreeRole"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/FreeRole/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForGSRig [
	"I return documentation reference for: GSRig"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/GSRig/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForHetColl [
	"I return documentation reference for: HetColl"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/HetColl/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForHomoFunc [
	"I return documentation reference for: HomoFunc"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/HomoFunc/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForIdentityRequired [
	^ '' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForImpAbs [
	"I return documentation reference for: ImpAbs"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/ImpAbs/index.html' .
]

{ #category : 'constants - class' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForKind [
	"I return documentation reference for: Kind"

	^ 'https://ontouml.readthedocs.io/en/latest/classes/sortals/kind/index.html' .
]

{ #category : 'constants - relationship' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForMaterial [
	"I return documentation reference for: Material"

	^ 'https://ontouml.readthedocs.io/en/latest/relationships/material/index.html' .
]

{ #category : 'constants - relationship' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForMediation [
	"I return documentation reference for: Mediation"

	^ 'https://ontouml.readthedocs.io/en/latest/relationships/mediation/index.html' .
]

{ #category : 'constants - relationship' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForMemberOf [
	"I return documentation reference for: MemberOf"

	^ 'https://ontouml.readthedocs.io/en/latest/relationships/aggregations/memberOf/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForMixIden [
	"I return documentation reference for: MixIden"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/MixIden/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForMixRig [
	"I return documentation reference for: MixRig"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/MixRig/index.html' .
]

{ #category : 'constants - class' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForMixin [
	"I return documentation reference for: Mixin"

	^ 'https://ontouml.readthedocs.io/en/latest/classes/nonsortals/mixin/index.html' .
]

{ #category : 'constants - class' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForMode [
	"I return documentation reference for: Mode"

	^ 'https://ontouml.readthedocs.io/en/latest/classes/aspects/mode/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForMultDep [
	"I return documentation reference for: MultDep"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/MultDep/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForPartOfGenSet [
	^ '' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForPartOver [
	"I return documentation reference for: PartOver"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/PartOver/index.html' .
]

{ #category : 'constants - class' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForPhase [
	"I return documentation reference for: Phase"

	^ 'https://ontouml.readthedocs.io/en/latest/classes/sortals/phase/index.html' .
]

{ #category : 'constants - class' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForPhaseMixin [
	"I return documentation reference for: PhaseMixin"

	^ 'https://ontouml.readthedocs.io/en/latest/classes/nonsortals/phasemixin/index.html' .
]

{ #category : 'constants - class' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForQuality [
	"I return documentation reference for: Quality"

	^ 'https://ontouml.readthedocs.io/en/latest/classes/aspects/quality/index.html' .
]

{ #category : 'constants - class' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForQuantity [
	"I return documentation reference for: Quantity"

	^ 'https://ontouml.readthedocs.io/en/latest/classes/sortals/quantity/index.html' .
]

{ #category : 'constants - class' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForRealtor [
	"I return documentation reference for: Realtor"

	^ 'https://ontouml.readthedocs.io/en/latest/classes/sortals/relator/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForRelComp [
	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/RelComp/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForRelOver [
	"I return documentation reference for: RelOver"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/RelOver/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForRelRig [
	"I return documentation reference for: RelRig"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/RelRig/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForRelSpec [
	"I return documentation reference for: RelSpec"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/RelSpec/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForRelationSource [
	^ '' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForRelationTarget [
	^ '' .
]

{ #category : 'constants - class' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForRelator [
	^ 'https://ontouml.readthedocs.io/en/latest/classes/sortals/relator/index.html'
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForRelatorMediationDependency [
	^ '' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForRepRel [
	"I return documentation reference for: RepRel"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/RepRel/index.html' .
]

{ #category : 'constants - class' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForRole [
	"I return documentation reference for: Role"

	^ 'https://ontouml.readthedocs.io/en/latest/classes/sortals/role/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForRoleMediationDependency [
	^ '' .
]

{ #category : 'constants - class' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForRoleMixin [
	^ 'https://ontouml.readthedocs.io/en/latest/classes/nonsortals/rolemixin/index.html'
]

{ #category : 'constants - class' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForRolemixin [
	"I return documentation reference for: Rolemixin"

	^ 'https://ontouml.readthedocs.io/en/latest/classes/nonsortals/rolemixin/index.html' .
]

{ #category : 'constants - relationship' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForStructuration [
	^ 'https://ontouml.readthedocs.io/en/latest/relationships/structuration/index.html'
]

{ #category : 'constants - relationship' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForSubCollectionOf [
	"I return documentation reference for: SubCollectionOf"

	^ 'https://ontouml.readthedocs.io/en/latest/relationships/aggregations/subCollectionOf/index.html' .
]

{ #category : 'constants - class' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForSubKind [
	^ 'https://ontouml.readthedocs.io/en/latest/classes/sortals/subkind/index.html'
]

{ #category : 'constants - relationship' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForSubQuantityOf [
	"I return documentation reference for: SubQuantityOf"

	^ 'https://ontouml.readthedocs.io/en/latest/relationships/aggregations/subQuantityOf/index.html' .
]

{ #category : 'constants - class' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForSubkind [
	"I return documentation reference for: Subkind"

	^ 'https://ontouml.readthedocs.io/en/latest/classes/sortals/subkind/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForUndefFormal [
	"I return documentation reference for: UndefFormal"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/UndefFormal/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForUndefPhase [
	"I return documentation reference for: UndefPhase"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/UndefPhase/index.html' .
]

{ #category : 'constants - antipattern' }
OPOntoUMLDotOrgReferences class >> getDefinitionReferenceForWholeOver [
	"I return documentation reference for: WholeOver"

	^ 'https://ontouml.readthedocs.io/en/latest/anti-patterns/WholeOver/index.html' .
]
