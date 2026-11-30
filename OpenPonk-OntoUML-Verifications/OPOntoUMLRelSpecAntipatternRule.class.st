"
I am verification for RelSpecs anti-pattern. 

Overriden methods: verifiedClass, verifyObject:withModel:

Documentation for RelSpecs anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForRelSpecs.
"
Class {
	#name : 'OPOntoUMLRelSpecAntipatternRule',
	#superclass : 'OPOntoUMLValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLRelSpecAntipatternRule class >> abbreviation [
	^ 'RelSpec'.
]

{ #category : 'accessing' }
OPOntoUMLRelSpecAntipatternRule class >> ruleCategory [

	^ #antipattern
]

{ #category : 'accessing' }
OPOntoUMLRelSpecAntipatternRule class >> targetClass [
	^ OPUMLAssociation .
]

{ #category : 'verification' }
OPOntoUMLRelSpecAntipatternRule >> createWarningMessageFor: aVerifiedObject and: aAssociation [

	^ self warningFor: aVerifiedObject text: (String streamContents: [ :stream |
				   stream << 'Association ' << (OntoUMLModelQuery getAssociationName: aVerifiedObject)
				   << ' is in RelSpecs anti-pattern with  ' << (OntoUMLModelQuery getAssociationName: aAssociation) ])
]

{ #category : 'verification' }
OPOntoUMLRelSpecAntipatternRule >> relSpecsExistsBetween: aAssociationA and: aAssociationB [
	| sourceA targetA sourceB targetB sourceAncestorsB targetAncestorsB |
	sourceA := OntoUMLModelQuery getSourceFrom: aAssociationA.
	targetA := OntoUMLModelQuery getTargetFrom: aAssociationA.
	sourceB := OntoUMLModelQuery getSourceFrom: aAssociationB.
	targetB := OntoUMLModelQuery getTargetFrom: aAssociationB.
	sourceAncestorsB := OntoUMLModelQuery getAncestorsFor: sourceB.
	sourceAncestorsB add: sourceB.	
	targetAncestorsB := OntoUMLModelQuery getAncestorsFor: targetB.
	targetAncestorsB add: targetB.	
	
	^ ((sourceAncestorsB includes: sourceA) and: (targetAncestorsB includes: targetA))
		or: ((sourceAncestorsB includes: targetA) and: (targetAncestorsB includes: sourceA)).
]

{ #category : 'validating' }
OPOntoUMLRelSpecAntipatternRule >> validateObject: aVerifiedObject inModel: aVerifiedModel [

	aVerifiedModel
		select: [ :element | (element isKindOf: OPUMLAssociation) and: element ~= aVerifiedObject ]
		thenDo: [ :association |
				(self relSpecsExistsBetween: aVerifiedObject and: association) ifTrue: [
					^ { (self createWarningMessageFor: aVerifiedObject and: association) } ] ].
	"else"
	^ {  }
]
