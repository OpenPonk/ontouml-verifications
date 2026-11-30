"
I am verification for MultDep anti-pattern. 

Overriden methods: verifiedClass, verifiedSterotypes, verifyObject:withModel:

Documentation for MultDep anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForMultDep.
"
Class {
	#name : 'OPOntoUMLMultDepAntipatternRule',
	#superclass : 'OPOntoUMLStereotypeValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLMultDepAntipatternRule class >> abbreviation [
	^ 'MultDep'.
]

{ #category : 'accessing' }
OPOntoUMLMultDepAntipatternRule class >> ruleCategory [

	^ #antipattern
]

{ #category : 'accessing' }
OPOntoUMLMultDepAntipatternRule class >> targetClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
OPOntoUMLMultDepAntipatternRule class >> verifiedStereotypes [ 
	^ { OntoUMLKind. OntoUMLQuantity. OntoUMLCollective. OntoUMLRole. OntoUMLPhase. OntoUMLSubKind. OntoUMLCategory. OntoUMLMixin. OntoUMLRoleMixin.}.
]

{ #category : 'verification' }
OPOntoUMLMultDepAntipatternRule >> checkForRelatorOverlap: aRelators [
	| accumulator tmpAccumulator |
	accumulator := Set new.
	aRelators do: 
		[ :relator | tmpAccumulator := OntoUMLModelQuery getAncestorsFor: relator.
			tmpAccumulator add: relator. 
			tmpAccumulator do: 
			[ :elementOrAncestor | (accumulator includes: elementOrAncestor)
				ifTrue: [ ^ true. ]
				ifFalse: [ accumulator add: elementOrAncestor.].
			].
		].
	^ false.
]

{ #category : 'verification' }
OPOntoUMLMultDepAntipatternRule >> relatorHierarchyExistsFor: aAssociationSet with: aVerifiedObject [
	| relators |
	relators := aAssociationSet collect: [ :association | (OntoUMLModelQuery getSourceFrom: association) = aVerifiedObject 
			ifFalse: [ (OntoUMLModelQuery getSourceFrom: association) ] 
			ifTrue: [ (OntoUMLModelQuery getTargetFrom: association) ] ].
	^ self checkForRelatorOverlap: relators.
]

{ #category : 'validating' }
OPOntoUMLMultDepAntipatternRule >> validateObject: aVerifiedObject inModel: aVerifiedModel [

	| associations |
	(OntoUMLModelQuery isStereotypeOf: aVerifiedObject oclKindOf: 'Sortal') ifFalse: [ ^ {  } ].
	associations := OntoUMLModelQuery
		                getAssociationsFrom: aVerifiedModel
		                withStereotype: OntoUMLMediation
		                filterBy: [ :object |
		                object memberEnds first type == aVerifiedObject or: object memberEnds second type == aVerifiedObject ].
	associations size < 2 ifTrue: [ ^ {  } ].
	(self relatorHierarchyExistsFor: associations with: aVerifiedObject) ifTrue: [ ^ {  } ].
	^ { (self warningFor: aVerifiedObject text: (String streamContents: [ :stream |
			    stream << 'Sortal ' << aVerifiedObject name << ' is directly connected to two or more mediations.' ])) }
]
