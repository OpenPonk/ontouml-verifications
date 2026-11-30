"
I am verification for WholeOver anti-pattern. 

Overriden methods: verifiedClass, verifiedSterotypes, verifyObject:withModel:

Documentation for WholeOver anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForWholeOver.
"
Class {
	#name : 'OPOntoUMLWholeOverAntipatternRule',
	#superclass : 'OPOntoUMLStereotypeValidationRule',
	#traits : 'OPTOntoUMLAncestorGatherer',
	#classTraits : 'OPTOntoUMLAncestorGatherer classTrait',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLWholeOverAntipatternRule class >> abbreviation [
	^ 'WholeOver'.
]

{ #category : 'constants' }
OPOntoUMLWholeOverAntipatternRule class >> partWholeAssociations [
	^ { OntoUMLSubCollectionOf. OntoUMLSubQuantityOf. OntoUMLMemberOf. OntoUMLComponentOf. }.
]

{ #category : 'accessing' }
OPOntoUMLWholeOverAntipatternRule class >> ruleCategory [

	^ #antipattern
]

{ #category : 'accessing' }
OPOntoUMLWholeOverAntipatternRule class >> targetClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
OPOntoUMLWholeOverAntipatternRule class >> verifiedStereotypes [
	^ { OntoUMLKind. OntoUMLCollective. OntoUMLQuantity. OntoUMLSubKind. OntoUMLPhase. OntoUMLRole. OntoUMLRoleMixin. OntoUMLCategory. OntoUMLMixin. }.
]

{ #category : 'verification' }
OPOntoUMLWholeOverAntipatternRule >> checkForOverlap: aPartEnds inModel: aModel [
	| accumulator tmpAccumulator |
	accumulator := Set new.
	aPartEnds do: 
		[ :end | tmpAccumulator := Set new.
			tmpAccumulator add: end type. 
			OntoUMLModelQuery getAncestorsFor: end type into: tmpAccumulator.
			OntoUMLModelQuery getDescendantsFor: end type from: aModel into: tmpAccumulator. 
			tmpAccumulator do: 
			[ :elementOrAncestor | (accumulator includes: elementOrAncestor)
				ifTrue: [ ^ true. ]
				ifFalse: [ accumulator add: elementOrAncestor.].
			].
		].
	^ false.
]

{ #category : 'verification' }
OPOntoUMLWholeOverAntipatternRule >> checkUpperMultiplicityFor: aPartEnds [
	^ (aPartEnds collect: [ :end | end upper = '*' ifTrue: [ Float infinity ] ifFalse: [ end upper ]]) sumNumbers >= 2.
]

{ #category : 'verification' }
OPOntoUMLWholeOverAntipatternRule >> getPartEndsFor: aWhole from: aModel [
	^ (OntoUMLModelQuery getAssociationsFrom: aModel filterBy: [ :association |
		(self class partWholeAssociations includes: (OntoUMLModelQuery getStereotypeClass: association))
			and: (OntoUMLModelQuery getSourceFrom: association) = aWhole ])
		collect:  [ :association | association memberEnds second. ].
]

{ #category : 'validating' }
OPOntoUMLWholeOverAntipatternRule >> validateObject: aVerifiedWhole inModel: aVerifiedModel [

	| partEnds |
	partEnds := self getPartEndsFor: aVerifiedWhole from: aVerifiedModel.
	((self checkUpperMultiplicityFor: partEnds) and: [ self checkForOverlap: partEnds inModel: aVerifiedModel ]) ifFalse: [ ^ {  } ].
	^ { (self warningFor: aVerifiedWhole text: (String streamContents: [ :stream |
				    stream << 'Whole '.
				    stream << aVerifiedWhole name.
				    stream << ' has multiple parts with possible overlap.' ])) }
]
