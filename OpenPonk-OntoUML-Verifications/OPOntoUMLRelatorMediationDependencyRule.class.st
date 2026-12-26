"
I am verification for RelatorMediationDependency rule. 

Overriden methods: verifiedClass, verifyObject:withModel:, verifiedStereotypes.

New methods: getMultiplicity:for:.
"
Class {
	#name : 'OPOntoUMLRelatorMediationDependencyRule',
	#superclass : 'OPOntoUMLStereotypeValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Verification-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Verification-Rules'
}

{ #category : 'accessing' }
OPOntoUMLRelatorMediationDependencyRule class >> abbreviation [
	^ 'RelatorMediationDependency'.
]

{ #category : 'accessing' }
OPOntoUMLRelatorMediationDependencyRule class >> targetClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
OPOntoUMLRelatorMediationDependencyRule class >> verifiedStereotypes [
	^ { OntoUMLRelator. }.
]

{ #category : 'verification' }
OPOntoUMLRelatorMediationDependencyRule >> getUpperBoundMultiplicityOf: aMediation for: aVerifiedObject [

	| multiplicity |
	multiplicity := aMediation memberEnds
		                detect: [ :mediationProperty | mediationProperty type ~= aVerifiedObject ]
		                ifNone: [ aMediation memberEnds second ].
	^ multiplicity lower
]

{ #category : 'validating' }
OPOntoUMLRelatorMediationDependencyRule >> validateObject: aVerifiedObject inModel: aVerifiedModel [

	| mediations totalMultiplicity |
	mediations := ((aVerifiedModel select: [ :element | element isKindOf: OPUMLAssociation ]) select: [ :association |
		               (self class getStereotype: association) class = OntoUMLMediation ]) select: [ :mediation |
		              mediation memberEnds anySatisfy: [ :property |
			              property type = aVerifiedObject or: property owningClass = aVerifiedObject ] ].
	mediations ifEmpty: [
			^ { (self
				   errorFor: aVerifiedObject
				   text: (self class getStereotype: aVerifiedObject) class name , ' has to be part of at least one mediation.') } ].
	totalMultiplicity := 0.
	mediations do: [ :mediation |
		totalMultiplicity := totalMultiplicity + (self getUpperBoundMultiplicityOf: mediation for: aVerifiedObject) ].
	totalMultiplicity < 2 ifTrue: [
			^ { (self errorFor: aVerifiedObject text: (self class getStereotype: aVerifiedObject) class name
				   , ' has to have total multiplicity on the other side of mediations equal or greater than 2.') } ].
	^ {  }
]
