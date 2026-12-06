"
I am verification for IdentityRequired rule. 

Overriden methods: verifiedClass, verifyObject:withModel:, verifiedStereotypes.

New methods: identityProviders, hasIdentity:, getSuperClassesFromModel:, countIdentitySources:fromModel:withAccumulator:.
"
Class {
	#name : 'OPOntoUMLIdentityRequiredRule',
	#superclass : 'OPOntoUMLStereotypeValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Verification-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Verification-Rules'
}

{ #category : 'accessing' }
OPOntoUMLIdentityRequiredRule class >> abbreviation [
	^ 'IdentityRequired'.
]

{ #category : 'accessing' }
OPOntoUMLIdentityRequiredRule class >> targetClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
OPOntoUMLIdentityRequiredRule class >> verifiedStereotypes [
	^ {OntoUMLSubKind. OntoUMLPhase. OntoUMLRole.}.
]

{ #category : 'verification' }
OPOntoUMLIdentityRequiredRule >> collectIdentitySources: aVerifiedObject fromModel: aVerifiedModel visited: aVisitedSet into: anIdentitySourcesSet [

	| stereotype branchVisited superclasses |
	(aVisitedSet includes: aVerifiedObject) ifTrue: [ ^ false ].
	stereotype := self class getStereotype: aVerifiedObject.
	(self hasIdentity: stereotype) ifTrue: [
			anIdentitySourcesSet add: aVerifiedObject.
			^ true ].
	branchVisited := aVisitedSet copy.
	branchVisited add: aVerifiedObject.
	superclasses := self directSuperclassesOf: aVerifiedObject inModel: aVerifiedModel.
	^ superclasses allSatisfy: [ :superclass |
			  self
				  collectIdentitySources: superclass
				  fromModel: aVerifiedModel
				  visited: branchVisited
				  into: anIdentitySourcesSet ]
]

{ #category : 'verification' }
OPOntoUMLIdentityRequiredRule >> countIdentitySources: aVerifiedObject fromModel: aVerifiedModel withAccumulator: aVerificationAccumulator [

	| identitySources |
	identitySources := Set new.
	(self
		 collectIdentitySources: aVerifiedObject
		 fromModel: aVerifiedModel
		 visited: aVerificationAccumulator
		 into: identitySources) ifFalse: [ ^ Float negativeInfinity ].
	^ identitySources size
]

{ #category : 'verification' }
OPOntoUMLIdentityRequiredRule >> hasIdentity: aVerifiedStereotype [
	^ self class identityProviders anySatisfy: [ :identityProvider | identityProvider = aVerifiedStereotype class ].
]

{ #category : 'validating' }
OPOntoUMLIdentityRequiredRule >> validateObject: aVerifiedObject inModel: aVerifiedModel [

	| identityCount verificationAccumulator |
	verificationAccumulator := Set new.
	identityCount := self countIdentitySources: aVerifiedObject fromModel: aVerifiedModel withAccumulator: verificationAccumulator.
	identityCount < 0 ifTrue: [
			^ { (self
				   errorFor: aVerifiedObject
				   text: (self class getStereotype: aVerifiedObject) class name , ' has loop in generalisation structure.') } ].
	identityCount = 0 ifTrue: [
		^ { (self errorFor: aVerifiedObject text: (self class getStereotype: aVerifiedObject) class name , ' has no identity.') } ].
	identityCount > 1 ifTrue: [
			^ { (self
				   errorFor: aVerifiedObject
				   text: (self class getStereotype: aVerifiedObject) class name , ' has multiple identity sources.') } ].
	^ {  }
]
