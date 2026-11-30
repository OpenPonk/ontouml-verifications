"
I am verification for PartOver anti-pattern. 

Overriden methods: verifiedClass, verifiedSterotypes, verifyObject:withModel:

Documentation for PartOver anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForPartOver.
"
Class {
	#name : 'OPOntoUMLPartOverAntipatternRule',
	#superclass : 'OPOntoUMLStereotypeValidationRule',
	#traits : 'OPTOntoUMLAncestorGatherer',
	#classTraits : 'OPTOntoUMLAncestorGatherer classTrait',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLPartOverAntipatternRule class >> abbreviation [
	^ 'PartOver'.
]

{ #category : 'constants' }
OPOntoUMLPartOverAntipatternRule class >> partWholeAssociations [
	^ { OntoUMLSubCollectionOf. OntoUMLSubQuantityOf. OntoUMLMemberOf. OntoUMLComponentOf. }.
]

{ #category : 'accessing' }
OPOntoUMLPartOverAntipatternRule class >> ruleCategory [

	^ #antipattern
]

{ #category : 'accessing' }
OPOntoUMLPartOverAntipatternRule class >> targetClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
OPOntoUMLPartOverAntipatternRule class >> verifiedStereotypes [
	^ { OntoUMLKind. OntoUMLCollective. OntoUMLQuantity. OntoUMLSubKind. OntoUMLPhase. OntoUMLRole. OntoUMLRoleMixin. OntoUMLCategory. OntoUMLMixin. }.
]

{ #category : 'verification' }
OPOntoUMLPartOverAntipatternRule >> checkForOverlap: aMediatedEnds [
	| accumulator tmpAccumulator |
	accumulator := Set new.
	aMediatedEnds do: 
		[ :association | tmpAccumulator := OntoUMLModelQuery getAncestorsFor: (OntoUMLModelQuery getSourceFrom: association).
			tmpAccumulator add: (OntoUMLModelQuery getSourceFrom: association). 
			tmpAccumulator do: 
			[ :elementOrAncestor | (accumulator includes: elementOrAncestor)
				ifTrue: [ ^ true. ]
				ifFalse: [ accumulator add: elementOrAncestor.].
			].
		].
	^ false.
]

{ #category : 'verification' }
OPOntoUMLPartOverAntipatternRule >> checkOverlapForMixins: aMixinCollection from: aModel [
	| children accumulator |
	accumulator := Set new.
	aMixinCollection do: [ :mixin | 
		children := (OntoUMLModelQuery getDescendantsFor: mixin from: aModel) 
			select: [ :entity | OntoUMLModelQuery isStereotypeOf: entity oclKindOf: 'Sortal' ].
		children do: [ :child | (accumulator includes: child) ifTrue: [ ^ true. ] ifFalse: [ accumulator add: child. ]. ]. ].	
	^ false.
]

{ #category : 'verification' }
OPOntoUMLPartOverAntipatternRule >> checkUpperMultiplicityFor: aPartWholeEnds [
	^ (aPartWholeEnds collect: [ :association | association memberEnds second upper = '*'
			ifTrue: [ Float infinity ]
			ifFalse: [ association memberEnds second upper ]]) sumNumbers >= 2.
	
]

{ #category : 'verification' }
OPOntoUMLPartOverAntipatternRule >> getPartWholeAssociationsFor: aPart from: aModel [
	^ OntoUMLModelQuery getAssociationsFrom: aModel filterBy: [ :association |
		(self class partWholeAssociations includes: (OntoUMLModelQuery getStereotype: association) class)
			and: ((OntoUMLModelQuery getTargetFrom: association) = aPart) ].
]

{ #category : 'validating' }
OPOntoUMLPartOverAntipatternRule >> validateObject: aVerifiedPart inModel: aVerifiedModel [

	| partWholeAs mixins |
	partWholeAs := self getPartWholeAssociationsFor: aVerifiedPart from: aVerifiedModel.
	partWholeAs ifEmpty: [ ^ {  } ].
	mixins := (partWholeAs collect: [ :association | OntoUMLModelQuery getSourceFrom: association ]) select: [ :entity |
		          OntoUMLModelQuery isStereotypeOf: entity oclKindOf: 'MixinClass' ].
	((self checkUpperMultiplicityFor: partWholeAs) and:
		 ((self checkForOverlap: partWholeAs) or: (self checkOverlapForMixins: mixins from: aVerifiedModel))) ifFalse: [ ^ {  } ].
	"else"
	^ { (self warningFor: aVerifiedPart text: aVerifiedPart name , ' is part of multiple wholes that have possible overlap.') }
]
