"
I am verification for PartOfGeneralizationSet rule. 

Overriden methods: verifiedClass, verifyObject:withModel:, verifiedStereotypes.
"
Class {
	#name : 'OPOntoUMLPartOfGeneralizationSetRule',
	#superclass : 'OPOntoUMLStereotypeValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Verification-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Verification-Rules'
}

{ #category : 'accessing' }
OPOntoUMLPartOfGeneralizationSetRule class >> abbreviation [
	^ 'PartOfGenSet'.
]

{ #category : 'accessing' }
OPOntoUMLPartOfGeneralizationSetRule class >> targetClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
OPOntoUMLPartOfGeneralizationSetRule class >> verifiedStereotypes [
	^ { OntoUMLPhase.}.
]

{ #category : 'validating' }
OPOntoUMLPartOfGeneralizationSetRule >> validateObject: aVerifiedObject inModel: aVerifiedModel [

	| generalizationSets |
	generalizationSets := aVerifiedObject generalizations flatCollect: [ :generalization | generalization generalizationSets ].
	generalizationSets ifEmpty: [
			^ { (self errorFor: aVerifiedObject text: (self class getStereotype: aVerifiedObject) class name
				   , ' has to be part of one or more generalisation sets that are disjoint and complete.') } ].
	((generalizationSets collect: [ :generalizationSet | generalizationSet isDisjoint and: generalizationSet isCovering ])
		 anySatisfy: [ :result | result not ]) ifTrue: [
			^ { (self errorFor: aVerifiedObject text: (self class getStereotype: aVerifiedObject) class name
				   , ' is part of one or more generalisation sets that are not disjoint or not complete.') } ].
	^ {  }
]
