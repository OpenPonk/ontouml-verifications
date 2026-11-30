"
Abstract base class for OntoUML validation rules that restrict applicability to model elements carrying specific OntoUML stereotypes.
"
Class {
	#name : 'OPOntoUMLStereotypeValidationRule',
	#superclass : 'OPOntoUMLValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Rules'
}

{ #category : 'accessing' }
OPOntoUMLStereotypeValidationRule class >> canValidate: anObject [

	^ (super canValidate: anObject) and: [ self canValidateStereotype: anObject ]
]

{ #category : 'accessing' }
OPOntoUMLStereotypeValidationRule class >> canValidateStereotype: anObject [

	| stereotype |
	stereotype := self getStereotype: anObject.
	stereotype ifNil: [ ^ false ].
	^ self verifiedStereotypes anySatisfy: [ :eachClass | eachClass = stereotype class ]
]

{ #category : 'testing' }
OPOntoUMLStereotypeValidationRule class >> isAbstract [

	^ self == OPOntoUMLStereotypeValidationRule
]

{ #category : 'constants' }
OPOntoUMLStereotypeValidationRule class >> verifiedStereotypes [
	^ {}.	
]
