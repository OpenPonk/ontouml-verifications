"
I am verification for Characterized rule. 

Overriden methods: verifiedClass, verifyObject:withModel:, verifiedStereotypes.

New methods: verifyMultiplicity:forCharacterization:.
"
Class {
	#name : 'OPOntoUMLCharacterizedRule',
	#superclass : 'OPOntoUMLStereotypeValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Verification-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Verification-Rules'
}

{ #category : 'accessing' }
OPOntoUMLCharacterizedRule class >> abbreviation [
	^ 'Characterized'.
]

{ #category : 'accessing' }
OPOntoUMLCharacterizedRule class >> targetClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
OPOntoUMLCharacterizedRule class >> verifiedStereotypes [
	^ { OntoUMLMode. OntoUMLQuality. }.
]

{ #category : 'validating' }
OPOntoUMLCharacterizedRule >> validateObject: aVerifiedObject inModel: aVerifiedModel [

	| characterizations |
	characterizations := (aVerifiedModel select: [ :element | element isKindOf: OPUMLAssociation ]) select: [ :association |
			                     (self class getStereotype: association) class = OntoUMLCharacterization and:
				                     (association memberEnds anySatisfy: [ :property | property type = aVerifiedObject ]) ].
	characterizations size < 1 ifTrue: [
			^ { (self
				   errorFor: aVerifiedObject
				   text: (self class getStereotype: aVerifiedObject) class name , ' has to have at least one characterization.') } ].
	^ characterizations flatCollect: [ :characterization |
		  self verifyMultiplicity: aVerifiedObject forCharacterization: characterization ]
]

{ #category : 'verification' }
OPOntoUMLCharacterizedRule >> verifyMultiplicity: aVerifiedObject forCharacterization: aCharacterization [

	| multiplicity |
	multiplicity := aCharacterization memberEnds
		                detect: [ :characterizationProperty | characterizationProperty type ~= aVerifiedObject ]
		                ifNone: [ aCharacterization memberEnds first ].
	(multiplicity lower = 1 and: [ multiplicity upper = 1 ]) ifFalse: [
			^ { (self errorFor: aVerifiedObject text: (self class getStereotype: aVerifiedObject) class name
				   , ' characterization is invalid because other end of characterization does not have multiplicity set to 1.') } ].
	^ {  }
]
