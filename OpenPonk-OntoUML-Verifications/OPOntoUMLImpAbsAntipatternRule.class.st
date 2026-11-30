"
I am verification for ImpAbs anti-pattern. 

Overriden methods: verifiedClass, verifyObject:withModel:

Documentation for ImpAbs anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForImpAbs.
"
Class {
	#name : 'OPOntoUMLImpAbsAntipatternRule',
	#superclass : 'OPOntoUMLValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLImpAbsAntipatternRule class >> abbreviation [
	^ 'ImpAbs'.
]

{ #category : 'accessing' }
OPOntoUMLImpAbsAntipatternRule class >> ruleCategory [

	^ #antipattern
]

{ #category : 'accessing' }
OPOntoUMLImpAbsAntipatternRule class >> targetClass [
	^ OPUMLAssociation.
]

{ #category : 'verification' }
OPOntoUMLImpAbsAntipatternRule >> checkNumberOfChildrenFor: aElementEnd from: aModel [
 	^ (OntoUMLModelQuery getChildrenOf: aElementEnd type from: aModel) size >= 2.
]

{ #category : 'verification' }
OPOntoUMLImpAbsAntipatternRule >> checkUpperMultiplicityFor: aEnd [

	^ aEnd upperBound = '*' or: [ aEnd upperBound >= 2 ]
]

{ #category : 'validating' }
OPOntoUMLImpAbsAntipatternRule >> validateObject: aVerifiedAssociation inModel: aVerifiedModel [

	| sourceEnd targetEnd |
	sourceEnd := OntoUMLModelQuery getSourceEndFrom: aVerifiedAssociation.
	targetEnd := OntoUMLModelQuery getTargetEndFrom: aVerifiedAssociation.
	(((self checkUpperMultiplicityFor: sourceEnd) and: (self checkNumberOfChildrenFor: sourceEnd from: aVerifiedModel)) or:
		 ((self checkUpperMultiplicityFor: targetEnd) and: (self checkNumberOfChildrenFor: targetEnd from: aVerifiedModel))) ifFalse: [
		^ {  } ].
	"else"
	^ { (self warningFor: aVerifiedAssociation text: (String streamContents: [ :stream |
				    stream << 'Association ' << (OntoUMLModelQuery getAssociationName: aVerifiedAssociation)
				    << ' is connected to element that has multiple subtypes and upper bound for its multiplicity is >= 2.' ])) }
]
