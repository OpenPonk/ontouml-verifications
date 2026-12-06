"
I am verification for BinOver anti-pattern. 

Overriden methods: verifiedClass, verifyObject:withModel:

Documentation for BinOver anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForBinOver.
"
Class {
	#name : 'OPOntoUMLBinOverAntipatternRule',
	#superclass : 'OPOntoUMLValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLBinOverAntipatternRule class >> abbreviation [
	^ 'BinOver'.
]

{ #category : 'constants' }
OPOntoUMLBinOverAntipatternRule class >> identityProviders [
	^ { OntoUMLKind. OntoUMLCollective. OntoUMLQuantity. OntoUMLRelator. OntoUMLMode. OntoUMLQuality. }
]

{ #category : 'accessing' }
OPOntoUMLBinOverAntipatternRule class >> ruleCategory [

	^ #antipattern
]

{ #category : 'accessing' }
OPOntoUMLBinOverAntipatternRule class >> targetClass [
	^ OPUMLAssociation.
]

{ #category : 'verification' }
OPOntoUMLBinOverAntipatternRule >> calculateIdentityPathFor: aSource withProvider: aIdentityProvider [
	| pathDictionary |
	pathDictionary := self getAncestorTreeFor: aSource withIdentityProvider: aIdentityProvider.
	^ self getIdentityPathFor: aSource withProvider: aIdentityProvider from: pathDictionary.
]

{ #category : 'verification' }
OPOntoUMLBinOverAntipatternRule >> checkBinOverFor: aSource and: aTarget from: aModel [

	| sourceStereotype targetStereotype sourceAndAncestors targetAndAncestors |
	sourceStereotype := OntoUMLModelQuery getStereotype: aSource.
	targetStereotype := OntoUMLModelQuery getStereotype: aTarget.
	sourceAndAncestors := OntoUMLModelQuery getAncestorsFor: aSource.
	sourceAndAncestors add: aSource.
	targetAndAncestors := OntoUMLModelQuery getAncestorsFor: aTarget.
	targetAndAncestors add: aTarget.

	aSource = aTarget ifTrue: [ ^ true ].
	(sourceAndAncestors includes: aTarget) ifTrue: [ ^ true ].
	(targetAndAncestors includes: aSource) ifTrue: [ ^ true ].
	((OntoUMLModelQuery is: sourceStereotype oclKindOf: 'Sortal') and: [ OntoUMLModelQuery is: targetStereotype oclKindOf: 'Sortal' ])
		ifTrue: [
				^ self
					  checkIdentityOverlapFor: aSource
					  withAncestors: sourceAndAncestors
					  and: aTarget
					  withAncestors: targetAndAncestors ].
	(({
		  OntoUMLRelator.
		  OntoUMLMode } includes: sourceStereotype class) and: [
			 {
				 OntoUMLRelator.
				 OntoUMLMode } includes: targetStereotype class ]) ifTrue: [
		^ self checkOverlapFor: sourceAndAncestors and: targetAndAncestors ].
	((OntoUMLModelQuery is: sourceStereotype oclKindOf: 'MixinClass') and: [
		 OntoUMLModelQuery is: targetStereotype oclKindOf: 'MixinClass' ]) ifTrue: [
		^ self checkBinOverForMixins: aSource and: aTarget from: aModel ].
	^ false
]

{ #category : 'verification' }
OPOntoUMLBinOverAntipatternRule >> checkBinOverForMixins: aSource and: aTarget from: aModel [
	| sourceChildren targetChildren sourceAncestors targetAncestors |
	sourceChildren := (OntoUMLModelQuery getDescendantsFor: aSource from: aModel)
		select: [ :entity | OntoUMLModelQuery isStereotypeOf: entity oclKindOf: 'Sortal' ].
	targetChildren := (OntoUMLModelQuery getDescendantsFor: aTarget from: aModel)
		select: [ :entity | OntoUMLModelQuery isStereotypeOf: entity oclKindOf: 'Sortal' ].
	(sourceChildren anySatisfy: [ :source | targetChildren includes: source ]) ifTrue: [ ^ true ].
	sourceAncestors := (OntoUMLModelQuery getAncestorsFor: aSource)
		select: [ :entity | OntoUMLModelQuery isStereotypeOf: entity oclKindOf: 'MixinClass' ].
	targetAncestors := (OntoUMLModelQuery getAncestorsFor: aTarget)
		select: [ :entity | OntoUMLModelQuery isStereotypeOf: entity oclKindOf: 'MixinClass' ].
	^ sourceChildren isEmpty and: (targetChildren isEmpty and: (sourceAncestors anySatisfy: [ :source | targetAncestors includes: source ]))
]

{ #category : 'verification' }
OPOntoUMLBinOverAntipatternRule >> checkIdentityOverlapFor: aSource withAncestors: aSourceAncestors and: aTarget withAncestors: aTargetAncestors [ 
	| sourceIdentityProviders targetIdentityProviders overlap sourcePath targetPath |
	sourceIdentityProviders := aSourceAncestors select: [ :entity |
		 self class identityProviders includes: (OntoUMLModelQuery getStereotypeClass: entity) ].
	targetIdentityProviders := aTargetAncestors select: [ :entity |
		 self class identityProviders includes: (OntoUMLModelQuery getStereotypeClass: entity) ].
	
	overlap := sourceIdentityProviders intersection: targetIdentityProviders.	
	(overlap size < 1) ifTrue: [ ^ false. ].
	^ overlap anySatisfy: [ :identityProvider | 
		sourcePath := self calculateIdentityPathFor: aSource withProvider: identityProvider.
		targetPath := self calculateIdentityPathFor: aTarget withProvider: identityProvider.
		self isDisjointMissingFor: sourcePath and: targetPath withIdentityProvider: identityProvider. ].
]

{ #category : 'verification' }
OPOntoUMLBinOverAntipatternRule >> checkOverlapFor: aSourceSet and: aTargetSet [
	^ aSourceSet anySatisfy: [ :source | aTargetSet includes: source ].
]

{ #category : 'verification' }
OPOntoUMLBinOverAntipatternRule >> getAncestorTreeFor: aSource withIdentityProvider: identityProvider [
	| pathDictionary queue openedSet closedSet entity |
	pathDictionary := Dictionary new.
	closedSet := Set new.
	openedSet := Set new.
	queue := WaitfreeQueue new.
	queue nextPut: aSource.
	openedSet add: aSource.
	[ queue isEmpty ] whileFalse: [
		entity := queue nextOrNil.
		closedSet add: entity.
		entity = identityProvider
			ifTrue: [ queue flush ]
			ifFalse: [
				entity generalizations do: [ :generalization |
					((closedSet includes: generalization general)
						or: (openedSet includes: generalization general))
						ifFalse: [
							openedSet add: generalization general.
							queue nextPut: generalization general.
							pathDictionary add: (generalization general -> generalization) ] ] ] ].
	^ pathDictionary
]

{ #category : 'verification' }
OPOntoUMLBinOverAntipatternRule >> getIdentityPathFor: aSource withProvider: aIdentityProvider from: aIdentityPathDictionary [
	| pathEntity pathGeneralization result |
	result := Dictionary new.
	pathEntity := aIdentityProvider.
	[pathEntity = aSource] whileFalse: 
		[ 	pathGeneralization := aIdentityPathDictionary at: pathEntity.
		 	result add: (pathEntity -> pathGeneralization).
			pathEntity := pathGeneralization specific. ].
	^ result.
]

{ #category : 'verification' }
OPOntoUMLBinOverAntipatternRule >> isDisjointMissingFor: sourcePath and: targetPath withIdentityProvider: identityProvider [
	| sourceGeneralization targetGeneralization commonGeneralizationSets |
	sourceGeneralization := sourcePath at: identityProvider.
	targetGeneralization := targetPath at: identityProvider.
	[ sourceGeneralization = targetGeneralization ] whileTrue: [ 
		sourceGeneralization := sourcePath at: sourceGeneralization specific.
		targetGeneralization := targetPath at: targetGeneralization specific. ].
	commonGeneralizationSets := sourceGeneralization generalizationSets select: [ :genSet |
		 targetGeneralization generalizationSets includes: genSet ].
	commonGeneralizationSets isEmpty ifTrue: [ ^ true. ].
	"else"
	^ commonGeneralizationSets anySatisfy: [ :genSet | (genSet isDisjoint) not. ].
]

{ #category : 'validating' }
OPOntoUMLBinOverAntipatternRule >> validateObject: aVerifiedAssociation inModel: aVerifiedModel [

	| source target |
	source := OntoUMLModelQuery getSourceFrom: aVerifiedAssociation.
	target := OntoUMLModelQuery getTargetFrom: aVerifiedAssociation.
	(self checkBinOverFor: source and: target from: aVerifiedModel) ifTrue: [
			^ { (self warningFor: aVerifiedAssociation text: (String streamContents: [ :stream |
						    stream nextPutAll: 'Both ends of the '.
						    stream nextPutAll: (OntoUMLModelQuery getAssociationName: aVerifiedAssociation).
						    stream nextPutAll: ' association can be represented by the same individual'.
						    source name ifNotNil: [ :sourceName |
								    stream nextPutAll: ': '.
								    stream nextPutAll: sourceName ] ])) } ].
	^ {  }
]
