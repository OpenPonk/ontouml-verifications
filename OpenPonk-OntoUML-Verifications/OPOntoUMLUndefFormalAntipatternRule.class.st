"
I am verification for UndefFormal anti-pattern. 

Overriden methods: verifiedClass, verifiedSterotypes, verifyObject:withModel:

Documentation for UndefFormal anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForUndefFormal.
"
Class {
	#name : 'OPOntoUMLUndefFormalAntipatternRule',
	#superclass : 'OPOntoUMLStereotypeAntipatternRule',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLUndefFormalAntipatternRule class >> abbreviation [
	^ 'UndefFormal'.
]

{ #category : 'accessing' }
OPOntoUMLUndefFormalAntipatternRule class >> targetClass [
	^ OPUMLAssociation.
]

{ #category : 'constants' }
OPOntoUMLUndefFormalAntipatternRule class >> verifiedStereotypes [
	^ { OntoUMLDomainFormal. }.
]

{ #category : 'verification' }
OPOntoUMLUndefFormalAntipatternRule >> qualitiesExistFor: aObject inModel: aModel [

	| ancestorsAndSelf characterisations |
	characterisations := OntoUMLModelQuery
		                     getAssociationsFrom: aModel
		                     withStereotype: OntoUMLCharacterization
		                     filterBy: [ :characterisation |
		                     (self class getStereotype: characterisation memberEnds second type) class == OntoUMLQuality ].
	characterisations ifEmpty: [ ^ false ].
	ancestorsAndSelf := self ancestorsAndSelfOf: aObject.
	^ characterisations anySatisfy: [ :characterisation | ancestorsAndSelf includes: characterisation memberEnds first type ]
]

{ #category : 'validating' }
OPOntoUMLUndefFormalAntipatternRule >> validateObject: aVerifiedAssociation inModel: aVerifiedModel [

	| source target result |
	source := aVerifiedAssociation memberEnds first type.
	target := (aVerifiedAssociation memberEnds at: 2) type.
	result := ((self attributesExistFor: source) or: (self qualitiesExistFor: source inModel: aVerifiedModel)) and:
		          ((self attributesExistFor: target) or: (self qualitiesExistFor: target inModel: aVerifiedModel)).
	result ifTrue: [ ^ {  } ].
	^ { (self warningFor: aVerifiedAssociation text: (String streamContents: [ :stream |
				    stream << 'Formal association ' << (OntoUMLModelQuery getAssociationName: aVerifiedAssociation)
				    << ' joins two elements and one or both of the elements don''t have attribute/quality.' ])) }
]
