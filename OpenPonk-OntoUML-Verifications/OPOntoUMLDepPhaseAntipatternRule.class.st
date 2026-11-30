"
I am verification for DepPhase anti-pattern. 

Overriden methods: verifiedClass, verifiedSterotypes, verifyObject:withModel:

Documentation for DepPhase anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForDepPhase.
"
Class {
	#name : 'OPOntoUMLDepPhaseAntipatternRule',
	#superclass : 'OPOntoUMLStereotypeValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLDepPhaseAntipatternRule class >> abbreviation [
	^ 'DepPhase'.
]

{ #category : 'accessing' }
OPOntoUMLDepPhaseAntipatternRule class >> ruleCategory [

	^ #antipattern
]

{ #category : 'accessing' }
OPOntoUMLDepPhaseAntipatternRule class >> targetClass [
	^ OPUMLAssociation.
]

{ #category : 'constants' }
OPOntoUMLDepPhaseAntipatternRule class >> verifiedStereotypes [
	^ { OntoUMLMediation. }.
]

{ #category : 'validating' }
OPOntoUMLDepPhaseAntipatternRule >> validateObject: aVerifiedMediation inModel: aVerifiedModel [

	| phases source target |
	phases := Bag new.
	source := OntoUMLModelQuery getSourceFrom: aVerifiedMediation.
	target := OntoUMLModelQuery getTargetFrom: aVerifiedMediation.

	(OntoUMLModelQuery getStereotypeClass: source) = OntoUMLPhase ifTrue: [ phases add: source ].
	(OntoUMLModelQuery getStereotypeClass: target) = OntoUMLPhase ifTrue: [ phases add: target ].
	phases size < 1 ifTrue: [ ^ {  } ].
	"else"
	^ phases collect: [ :phase |
			  self
				  warningFor: phase
				  text: (String streamContents: [ :stream | stream << 'Phase ' << phase name << ' is part of Mediation association.' ]) ]
]
