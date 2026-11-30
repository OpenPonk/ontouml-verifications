"
I am verification for RelComp anti-pattern. 

Overriden methods: verifiedClass, verifyObject:withModel:

Documentation for RelComp anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForRelComp.
"
Class {
	#name : 'OPOntoUMLRelCompAntipatternRule',
	#superclass : 'OPOntoUMLValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLRelCompAntipatternRule class >> abbreviation [
	^ 'RelComp'.
]

{ #category : 'accessing' }
OPOntoUMLRelCompAntipatternRule class >> ruleCategory [

	^ #antipattern
]

{ #category : 'accessing' }
OPOntoUMLRelCompAntipatternRule class >> targetClass [
	^ OPUMLAssociation.
]

{ #category : 'verification' }
OPOntoUMLRelCompAntipatternRule >> checkBoundsFor: aEnd [

	| upper lower |
	upper := aEnd upperBound = '*'
		         ifTrue: [ Float infinity ]
		         ifFalse: [ aEnd upperBound ].
	lower := aEnd lowerBound.
	^ upper > 1 and: [ lower > 0 ]
]

{ #category : 'verification' }
OPOntoUMLRelCompAntipatternRule >> createWarningMessageFor: aVerifiedObject and: aAssociation [

	^ self warningFor: aVerifiedObject text: (String streamContents: [ :stream |
				   stream << 'Association ' << (OntoUMLModelQuery getAssociationName: aVerifiedObject) << ' is in RelComp anti-pattern with  '
				   << (OntoUMLModelQuery getAssociationName: aAssociation) ])
]

{ #category : 'verification' }
OPOntoUMLRelCompAntipatternRule >> relCompExistsBetween: aAssociationA and: aAssociationB [
	| sourceA targetA sourceB targetB sourceAncestorsB targetAncestorsB |	
	aAssociationA = aAssociationB ifTrue: [ ^ false. ].	
	(self checkBoundsFor: (OntoUMLModelQuery getTargetEndFrom: aAssociationA)) ifFalse: [ ^ false. ].
	
	sourceA := OntoUMLModelQuery getSourceFrom: aAssociationA.
	targetA := OntoUMLModelQuery getTargetFrom: aAssociationA.
	sourceB := OntoUMLModelQuery getSourceFrom: aAssociationB.
	targetB := OntoUMLModelQuery getTargetFrom: aAssociationB.
	sourceAncestorsB := OntoUMLModelQuery getAncestorsFor: sourceB.
	sourceAncestorsB add: sourceB.	
	targetAncestorsB := OntoUMLModelQuery getAncestorsFor: targetB.
	targetAncestorsB add: targetB.
	
	^ ((sourceAncestorsB includes: targetA) and: (targetAncestorsB includes: targetA))
		or: ((sourceAncestorsB includes: sourceA) and: (targetAncestorsB includes: sourceA)).
]

{ #category : 'validating' }
OPOntoUMLRelCompAntipatternRule >> validateObject: aVerifiedObject inModel: aVerifiedModel [

	aVerifiedModel
		select: [ :element | (element isKindOf: OPUMLAssociation) and: element ~= aVerifiedObject ]
		thenDo: [ :association |
				(self relCompExistsBetween: aVerifiedObject and: association) ifTrue: [
					^ { (self createWarningMessageFor: aVerifiedObject and: association) } ] ].
	"else"
	^ {  }
]
