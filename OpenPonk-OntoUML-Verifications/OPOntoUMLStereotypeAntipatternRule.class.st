"
Abstract base class for OntoUML anti-pattern detection rules that restrict applicability to model elements carrying specific OntoUML stereotypes.
"
Class {
	#name : 'OPOntoUMLStereotypeAntipatternRule',
	#superclass : 'OPOntoUMLStereotypeValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Rules'
}

{ #category : 'testing' }
OPOntoUMLStereotypeAntipatternRule class >> isAbstract [

	^ self == OPOntoUMLStereotypeAntipatternRule
]

{ #category : 'accessing' }
OPOntoUMLStereotypeAntipatternRule class >> ruleCategory [

	^ #antipattern
]
