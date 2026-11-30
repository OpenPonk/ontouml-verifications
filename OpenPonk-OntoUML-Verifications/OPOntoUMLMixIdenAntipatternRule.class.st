"
I am verification for MixIden anti-pattern. 

Overriden methods: verifiedClass, verifiedSterotypes, verifyObject:withModel:

Documentation for MixIden anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForMixIden.
"
Class {
	#name : 'OPOntoUMLMixIdenAntipatternRule',
	#superclass : 'OPOntoUMLStereotypeValidationRule',
	#traits : 'OPTOntoUMLAncestorGatherer',
	#classTraits : 'OPTOntoUMLAncestorGatherer classTrait',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLMixIdenAntipatternRule class >> abbreviation [
	^ 'MixIden'.
]

{ #category : 'constants' }
OPOntoUMLMixIdenAntipatternRule class >> identityProviders [
	^ { OntoUMLKind. OntoUMLCollective. OntoUMLQuantity. OntoUMLRelator. OntoUMLMode. OntoUMLQuality. }
]

{ #category : 'accessing' }
OPOntoUMLMixIdenAntipatternRule class >> ruleCategory [

	^ #antipattern
]

{ #category : 'accessing' }
OPOntoUMLMixIdenAntipatternRule class >> targetClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
OPOntoUMLMixIdenAntipatternRule class >> verifiedStereotypes [
	^ {OntoUMLMixin. OntoUMLRoleMixin. OntoUMLCategory. OntoUMLPhaseMixin. }.
]

{ #category : 'verification' }
OPOntoUMLMixIdenAntipatternRule >> checkForIdentityOverlapFor: aElements [

	| identityProviders |
	identityProviders := aElements collect: [ :element | self getIdentityProviderFor: element ] as: Set.
	^ (identityProviders includes: nil) not and: identityProviders size = 1
]

{ #category : 'verification' }
OPOntoUMLMixIdenAntipatternRule >> getIdentityProviderFor: aElement [
	| identityProvider accumulator |
	(self providesIdentity: aElement) ifTrue: [ ^ aElement ].
	accumulator := Set new.
	accumulator add: aElement.
	aElement generalizations do: [ :generalization |
		identityProvider := self getIdentityProviderFor: generalization general withAccumulator: accumulator.
		identityProvider ifNotNil: [ ^ identityProvider ] ].
	^ nil
]

{ #category : 'verification' }
OPOntoUMLMixIdenAntipatternRule >> getIdentityProviderFor: aElement withAccumulator: aAccumulator [
	| identityProvider |
	(self providesIdentity: aElement) ifTrue: [ ^ aElement ].
	(aAccumulator includes: aElement) ifTrue: [ ^ nil ].
	aAccumulator add: aElement.
	aElement generalizations do: [ :generalization |
		identityProvider := self getIdentityProviderFor: generalization general withAccumulator: aAccumulator.
		identityProvider ifNotNil: [ ^ identityProvider ] ].
	^ nil
]

{ #category : 'verification' }
OPOntoUMLMixIdenAntipatternRule >> providesIdentity: aElement [
	^ self class identityProviders includes: (OntoUMLModelQuery getStereotypeClass: aElement).
]

{ #category : 'validating' }
OPOntoUMLMixIdenAntipatternRule >> validateObject: aVerifiedObject inModel: aVerifiedModel [

	| subtypes |
	subtypes := OntoUMLModelQuery getChildrenOf: aVerifiedObject from: aVerifiedModel.
	((subtypes allSatisfy: [ :subtype | OntoUMLModelQuery isStereotypeOf: subtype oclKindOf: 'Sortal' ]) and:
		 (self checkForIdentityOverlapFor: subtypes)) ifFalse: [ ^ {  } ].
	"else"
	^ { (self
		   warningFor: aVerifiedObject
		   text: aVerifiedObject name , ' has only sortal subtypes that follow the same identity principle.') }
]
