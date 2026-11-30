"
I am verification for MixRig anti-pattern. 

Overriden methods: verifiedClass, verifiedSterotypes, verifyObject:withModel:

Documentation for MixRig anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForMixRig.
"
Class {
	#name : 'OPOntoUMLMixRigAntipatternRule',
	#superclass : 'OPOntoUMLStereotypeValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLMixRigAntipatternRule class >> abbreviation [
	^ 'MixRig'.
]

{ #category : 'constants' }
OPOntoUMLMixRigAntipatternRule class >> getAntiRigidTypes [
	^ { OntoUMLRole. OntoUMLRoleMixin. OntoUMLPhase. OntoUMLPhaseMixin. }.
]

{ #category : 'constants' }
OPOntoUMLMixRigAntipatternRule class >> getRigidTypes [
	^ {  OntoUMLKind. OntoUMLSubKind. OntoUMLCollective. OntoUMLQuantity. OntoUMLRelator. OntoUMLMode. OntoUMLQuality. OntoUMLCategory. }.
]

{ #category : 'accessing' }
OPOntoUMLMixRigAntipatternRule class >> ruleCategory [

	^ #antipattern
]

{ #category : 'accessing' }
OPOntoUMLMixRigAntipatternRule class >> targetClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
OPOntoUMLMixRigAntipatternRule class >> verifiedStereotypes [
	^ { OntoUMLMixin. }.
]

{ #category : 'verification' }
OPOntoUMLMixRigAntipatternRule >> getDescendantsOfMixin: aMixin withModel: aModel into: aCollection [

	| subtypes mixins |
	subtypes := (OntoUMLModelQuery getChildrenOf: aMixin from: aModel) asSet.
	mixins := subtypes select: [ :subtype | (OntoUMLModelQuery getStereotypeClass: subtype) = OntoUMLMixin ].
	mixins := mixins reject: [ :mixin | aCollection includes: mixin ].
	aCollection addAll: subtypes.
	mixins do: [ :mixin | self getDescendantsOfMixin: mixin withModel: aModel into: aCollection ]
]

{ #category : 'validating' }
OPOntoUMLMixRigAntipatternRule >> validateObject: aVerifiedObject inModel: aVerifiedModel [

	| subtypes hasRigidSubtypes hasAntiRigidSubtypes |
	subtypes := OntoUMLModelQuery getChildrenOf: aVerifiedObject from: aVerifiedModel.
	subtypes
		select: [ :subtype | (OntoUMLModelQuery getStereotypeClass: subtype) = OntoUMLMixin ]
		thenDo: [ :mixin | self getDescendantsOfMixin: mixin withModel: aVerifiedModel into: subtypes ].
	hasRigidSubtypes := subtypes anySatisfy: [ :element |
		                    self class getRigidTypes includes: (OntoUMLModelQuery getStereotypeClass: element) ].
	hasAntiRigidSubtypes := subtypes anySatisfy: [ :element |
		                        self class getAntiRigidTypes includes: (OntoUMLModelQuery getStereotypeClass: element) ].
	(subtypes asSet size = 1 or: (hasRigidSubtypes and: hasAntiRigidSubtypes) not) ifTrue: [
			^ { (self
				   warningFor: aVerifiedObject
				   text:
				   (String streamContents: [ :stream | stream << 'All subtypes of Mixin ' << aVerifiedObject name << ' have same rigidity.' ])) } ].
	"else"
	^ {  }
]
