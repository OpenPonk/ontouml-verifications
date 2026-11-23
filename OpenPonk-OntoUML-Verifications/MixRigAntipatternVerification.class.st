"
I am verification for MixRig anti-pattern. 

Overriden methods: verifiedClass, verifiedSterotypes, verifyObject:withModel:

Documentation for MixRig anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForMixRig.
"
Class {
	#name : 'MixRigAntipatternVerification',
	#superclass : 'StereotypeVerification',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Classes',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Classes'
}

{ #category : 'constants' }
MixRigAntipatternVerification class >> abbreviation [
	^ 'MixRig'.
]

{ #category : 'constants' }
MixRigAntipatternVerification class >> getAntiRigidTypes [
	^ { OntoUMLRole. OntoUMLRoleMixin. OntoUMLPhase. OntoUMLPhaseMixin. }.
]

{ #category : 'constants' }
MixRigAntipatternVerification class >> getRigidTypes [
	^ {  OntoUMLKind. OntoUMLSubKind. OntoUMLCollective. OntoUMLQuantity. OntoUMLRelator. OntoUMLMode. OntoUMLQuality. OntoUMLCategory. }.
]

{ #category : 'constants' }
MixRigAntipatternVerification class >> verifiedClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
MixRigAntipatternVerification class >> verifiedStereotypes [
	^ { OntoUMLMixin. }.
]

{ #category : 'verification' }
MixRigAntipatternVerification >> getDescendantsOfMixin: aMixin withModel: aModel into: aCollection [

	| subtypes mixins |
	subtypes := (OntoUMLModelQuery getChildrenOf: aMixin from: aModel) asSet.
	mixins := subtypes select: [ :subtype | (OntoUMLModelQuery getStereotypeClass: subtype) = OntoUMLMixin ].
	mixins := mixins reject: [ :mixin | aCollection includes: mixin ].
	aCollection addAll: subtypes.
	mixins do: [ :mixin | self getDescendantsOfMixin: mixin withModel: aModel into: aCollection ]
]

{ #category : 'verification' }
MixRigAntipatternVerification >> verifyObject: aVerifiedObject withModel: aVerifiedModel [
	| subtypes hasRigidSubtypes hasAntiRigidSubtypes |
	subtypes := OntoUMLModelQuery getChildrenOf: aVerifiedObject from: aVerifiedModel.
	(subtypes select: [ :subtype |
		 (OntoUMLModelQuery getStereotypeClass: subtype) = OntoUMLMixin. ]) do:
		[ :mixin | self getDescendantsOfMixin: mixin withModel: aVerifiedModel into: subtypes ].
	hasRigidSubtypes := subtypes anySatisfy: [ :element |
		self class getRigidTypes includes: (OntoUMLModelQuery getStereotypeClass: element) ].
	hasAntiRigidSubtypes := subtypes anySatisfy: [ :element |
		self class getAntiRigidTypes includes: (OntoUMLModelQuery getStereotypeClass: element) ].
	((subtypes asSet size = 1) or: (hasRigidSubtypes and: hasAntiRigidSubtypes) not) ifTrue: 
		[ ^ { VerificationMessageWarning createFor: aVerifiedObject 
				withVerification: self 
				withText: 'All subtypes of Mixin ' , aVerifiedObject name , ' have same rigidity.'
				documentationReference: OntoUMLDotOrgReferences getDefinitionReferenceForMixRig. }. ].
	"else" ^{}.
]
