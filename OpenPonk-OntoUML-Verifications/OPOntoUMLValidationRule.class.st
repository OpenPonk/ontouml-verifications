"
Abstract base class for OntoUML model validation and anti-pattern rules using exact UML element class matching and OntoUML documentation lookups.
"
Class {
	#name : 'OPOntoUMLValidationRule',
	#superclass : 'OPValidationRule',
	#traits : 'TProfileGatherer',
	#classTraits : 'TProfileGatherer classTrait',
	#category : 'OpenPonk-OntoUML-Verifications-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Rules'
}

{ #category : 'accessing' }
OPOntoUMLValidationRule class >> abbreviation [

	^ self name asString
]

{ #category : 'accessing' }
OPOntoUMLValidationRule class >> canValidate: anObject [

	^ anObject class = self targetClass
]

{ #category : 'accessing' }
OPOntoUMLValidationRule class >> documentationUrl [

	self isAbstract ifTrue: [ ^ '' ].
	^ OPOntoUMLDotOrgReferences getDefinitionReferenceForClass: self
]

{ #category : 'testing' }
OPOntoUMLValidationRule class >> isAbstract [

	^ self == OPOntoUMLValidationRule
]

{ #category : 'accessing' }
OPOntoUMLValidationRule class >> ruleCategory [

	^ #verification
]

{ #category : 'accessing' }
OPOntoUMLValidationRule class >> ruleName [

	^ self abbreviation
]

{ #category : 'validating' }
OPOntoUMLValidationRule >> defaultDocumentationReferenceFor: anObject [

	| ruleUrl |
	ruleUrl := self class documentationUrl.
	ruleUrl isNotEmpty ifTrue: [ ^ ruleUrl ].
	^ OPOntoUMLDotOrgReferences getDefinitionReferenceFor: anObject
]
