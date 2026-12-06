"
Abstract base class for OntoUML anti-pattern detection rules that validate model elements by exact UML metaclass without restricting applied stereotypes.
"
Class {
	#name : 'OPOntoUMLAntipatternRule',
	#superclass : 'OPOntoUMLValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Rules'
}

{ #category : 'testing' }
OPOntoUMLAntipatternRule class >> isAbstract [

	^ self == OPOntoUMLAntipatternRule
]

{ #category : 'accessing' }
OPOntoUMLAntipatternRule class >> ruleCategory [

	^ #antipattern
]
