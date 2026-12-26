"
I am verification for PartOver anti-pattern. 

Overriden methods: verifiedClass, verifiedSterotypes, verifyObject:withModel:

Documentation for PartOver anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForPartOver.
"
Class {
	#name : 'OPOntoUMLPartOverAntipatternRule',
	#superclass : 'OPOntoUMLStereotypeAntipatternRule',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLPartOverAntipatternRule class >> abbreviation [
	^ 'PartOver'.
]

{ #category : 'accessing' }
OPOntoUMLPartOverAntipatternRule class >> targetClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
OPOntoUMLPartOverAntipatternRule class >> verifiedStereotypes [

	^ {
		  OntoUMLKind.
		  OntoUMLCollective.
		  OntoUMLQuantity.
		  OntoUMLSubKind.
		  OntoUMLPhase.
		  OntoUMLRole.
		  OntoUMLRoleMixin.
		  OntoUMLPhaseMixin.
		  OntoUMLCategory.
		  OntoUMLMixin }
]

{ #category : 'verification' }
OPOntoUMLPartOverAntipatternRule >> checkForOverlap: aMediatedEnds [

	^ self hasAncestorOverlapIn: (aMediatedEnds collect: [ :association | OntoUMLModelQuery getSourceFrom: association ])
]

{ #category : 'verification' }
OPOntoUMLPartOverAntipatternRule >> checkUpperMultiplicityFor: aPartWholeEnds [

	^ (self totalUpperMultiplicityOf: (aPartWholeEnds collect: [ :association | association memberEnds second ])) >= 2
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
	mixins := partWholeAs
		          collect: [ :association | OntoUMLModelQuery getSourceFrom: association ]
		          thenSelect: [ :entity | OntoUMLModelQuery isStereotypeOf: entity oclKindOf: 'MixinClass' ].
	((self checkUpperMultiplicityFor: partWholeAs) and: [
		 (self checkForOverlap: partWholeAs) or: [ self checkOverlapForMixins: mixins from: aVerifiedModel ] ]) ifFalse: [ ^ {  } ].
	^ { (self
		   warningFor: aVerifiedPart
		   text: (self displayNameFor: aVerifiedPart) , ' is part of multiple wholes that have possible overlap.') }
]
