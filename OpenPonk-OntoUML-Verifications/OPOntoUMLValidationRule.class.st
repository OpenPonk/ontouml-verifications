"
Abstract base class for OntoUML model validation and anti-pattern rules using exact UML element class matching and OntoUML documentation lookups.
"
Class {
	#name : 'OPOntoUMLValidationRule',
	#superclass : 'OPValidationRule',
	#traits : 'TProfileGatherer',
	#classTraits : 'TProfileGatherer classTrait',
	#category : 'OpenPonk-OntoUML-Verifications-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Rules'
}

{ #category : 'accessing' }
OPOntoUMLValidationRule class >> abbreviation [

	^ self name asString
]

{ #category : 'constants' }
OPOntoUMLValidationRule class >> antiRigidTypes [

	^ {
		  OntoUMLRole.
		  OntoUMLRoleMixin.
		  OntoUMLPhase.
		  OntoUMLPhaseMixin }
]

{ #category : 'accessing' }
OPOntoUMLValidationRule class >> canValidate: anObject [

	^ anObject class = self targetClass
]

{ #category : 'accessing' }
OPOntoUMLValidationRule class >> documentationUrl [

	self isAbstract ifTrue: [ ^ '' ].
	^ OPOntoUMLDotOrgReferences getDefinitionReferenceForClass: self
]

{ #category : 'constants' }
OPOntoUMLValidationRule class >> identityProviders [

	^ {
		  OntoUMLKind.
		  OntoUMLCollective.
		  OntoUMLQuantity.
		  OntoUMLRelator.
		  OntoUMLMode.
		  OntoUMLQuality }
]

{ #category : 'testing' }
OPOntoUMLValidationRule class >> isAbstract [

	^ self == OPOntoUMLValidationRule
]

{ #category : 'constants' }
OPOntoUMLValidationRule class >> partWholeAssociations [

	^ {
		  OntoUMLSubCollectionOf.
		  OntoUMLSubQuantityOf.
		  OntoUMLMemberOf.
		  OntoUMLComponentOf }
]

{ #category : 'constants' }
OPOntoUMLValidationRule class >> rigidTypes [

	^ {
		  OntoUMLKind.
		  OntoUMLSubKind.
		  OntoUMLCollective.
		  OntoUMLQuantity.
		  OntoUMLRelator.
		  OntoUMLMode.
		  OntoUMLQuality.
		  OntoUMLCategory }
]

{ #category : 'accessing' }
OPOntoUMLValidationRule class >> ruleCategory [

	^ #verification
]

{ #category : 'accessing' }
OPOntoUMLValidationRule class >> ruleName [

	^ self abbreviation
]

{ #category : 'verification' }
OPOntoUMLValidationRule >> ancestorsAndSelfOf: anElement [

	^ (OntoUMLModelQuery getAncestorsFor: anElement)
		  add: anElement;
		  yourself
]

{ #category : 'verification' }
OPOntoUMLValidationRule >> attributesExistFor: anElement [

	^ (anElement oclIsKindOf: #Class) and: [ anElement ownedAttributes isNotNil and: [ anElement ownedAttributes isNotEmpty ] ]
]

{ #category : 'verification' }
OPOntoUMLValidationRule >> checkOverlapForMixins: aMixinCollection from: aModel [

	| accumulator |
	accumulator := Set new.
	aMixinCollection do: [ :mixin |
			(self sortalDescendantsOf: mixin in: aModel) do: [ :child |
					(accumulator includes: child)
						ifTrue: [ ^ true ]
						ifFalse: [ accumulator add: child ] ] ].
	^ false
]

{ #category : 'validating' }
OPOntoUMLValidationRule >> defaultDocumentationReferenceFor: anObject [

	| ruleUrl |
	ruleUrl := self class documentationUrl.
	ruleUrl isNotEmpty ifTrue: [ ^ ruleUrl ].
	^ OPOntoUMLDotOrgReferences getDefinitionReferenceFor: anObject
]

{ #category : 'verification' }
OPOntoUMLValidationRule >> directSuperclassesOf: anElement inModel: aModel [

	^ aModel
		  select: [ :element | element class = OPUMLGeneralization and: [ element specific = anElement ] ]
		  thenCollect: [ :generalization | generalization general ]
]

{ #category : 'verification' }
OPOntoUMLValidationRule >> displayNameFor: anElement [

	^ anElement name ifNil: [ 'unnamed' ]
]

{ #category : 'verification' }
OPOntoUMLValidationRule >> fulfillsRelationalDependency: aRelation [

	| sourceLowerBound targetLowerBound |
	sourceLowerBound := (OntoUMLModelQuery getSourceEndFrom: aRelation) lower.
	targetLowerBound := (OntoUMLModelQuery getTargetEndFrom: aRelation) lower.
	^ sourceLowerBound >= 1 and: [ targetLowerBound >= 1 ]
]

{ #category : 'verification' }
OPOntoUMLValidationRule >> hasAncestorOverlapIn: anElementCollection [

	| accumulator |
	accumulator := Set new.
	anElementCollection do: [ :eachElement |
			(self ancestorsAndSelfOf: eachElement) do: [ :elementOrAncestor |
					(accumulator includes: elementOrAncestor)
						ifTrue: [ ^ true ]
						ifFalse: [ accumulator add: elementOrAncestor ] ] ].
	^ false
]

{ #category : 'verification' }
OPOntoUMLValidationRule >> isMandatoryRelationConnectedTo: anObjectCollection withModel: aVerifiedModel [

	| relations |
	relations := OntoUMLModelQuery getAssociationsFrom: aVerifiedModel filterBy: [ :association |
			             ({
				              OntoUMLMediation.
				              OntoUMLMaterial.
				              OntoUMLComponentOf.
				              OntoUMLMemberOf.
				              OntoUMLSubCollectionOf } includes: (self class getStereotypeClass: association)) and: [
				             association memberEnds anySatisfy: [ :end | anObjectCollection includes: end type ] ] ].
	^ relations anySatisfy: [ :relation | self fulfillsRelationalDependency: relation ]
]

{ #category : 'verification' }
OPOntoUMLValidationRule >> numericUpperBoundOf: aProperty [

	| upperBound |
	upperBound := aProperty upper.
	upperBound = '*' ifTrue: [ ^ Float infinity ].
	^ upperBound isNumber
		  ifTrue: [ upperBound ]
		  ifFalse: [ 0 ]
]

{ #category : 'verification' }
OPOntoUMLValidationRule >> sortalDescendantsOf: anElement in: aModel [

	^ (OntoUMLModelQuery getDescendantsFor: anElement from: aModel) select: [ :descendant |
		  OntoUMLModelQuery isStereotypeOf: descendant oclKindOf: 'Sortal' ]
]

{ #category : 'verification' }
OPOntoUMLValidationRule >> totalUpperMultiplicityOf: aPropertyCollection [

	^ (aPropertyCollection collect: [ :eachEnd | self numericUpperBoundOf: eachEnd ]) sumNumbers
]
