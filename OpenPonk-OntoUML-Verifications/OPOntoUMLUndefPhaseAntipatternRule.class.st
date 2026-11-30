"
I am verification for UndefPhase anti-pattern. 

Overriden methods: verifiedClass, verifiedSterotypes, verifyObject:withModel:

Documentation for UndefPhase anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForUndefPhase.
"
Class {
	#name : 'OPOntoUMLUndefPhaseAntipatternRule',
	#superclass : 'OPOntoUMLValidationRule',
	#traits : 'OPTOntoUMLAncestorGatherer',
	#classTraits : 'OPTOntoUMLAncestorGatherer classTrait',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLUndefPhaseAntipatternRule class >> abbreviation [
	^ 'UndefPhase'.
]

{ #category : 'accessing' }
OPOntoUMLUndefPhaseAntipatternRule class >> canValidate: aVerifiedObject [
	"Checks that aVerifiedObject is generalization set."

	(super canValidate: aVerifiedObject) ifFalse: [ ^ false ].
	"Checks that generalization set contains at least one generalization."
	aVerifiedObject generalizations ifEmpty: [ ^ false ].
	"Checks that the general is not non-sortal."
	(OntoUMLModelQuery isStereotypeOf: aVerifiedObject generalizations first general oclKindOf: 'MixinClass') ifTrue: [ ^ false ].
	"Allow only if all specifics are phases."
	^ aVerifiedObject generalizations allSatisfy: [ :generalization |
		  (OntoUMLModelQuery getStereotypeClass: generalization specific) = OntoUMLPhase ]
]

{ #category : 'accessing' }
OPOntoUMLUndefPhaseAntipatternRule class >> ruleCategory [

	^ #antipattern
]

{ #category : 'accessing' }
OPOntoUMLUndefPhaseAntipatternRule class >> targetClass [
	^ OPUMLGeneralizationSet.
]

{ #category : 'verification' }
OPOntoUMLUndefPhaseAntipatternRule >> aspectsExistFor: aElement inModel: aModel [
	^ self aspectsExistFor: aElement inModel: aModel includeAncestors: true. 
]

{ #category : 'verification' }
OPOntoUMLUndefPhaseAntipatternRule >> aspectsExistFor: aElement inModel: aModel includeAncestors: aIncludeBoolean [
	| ancestorsAndSelf characterisations |
	characterisations := OntoUMLModelQuery getAssociationsFrom: aModel
		withStereotype: OntoUMLCharacterization 
		filterBy: [ :characterisation |
			OntoUMLModelQuery isStereotypeOf: (characterisation memberEnds second type) oclKindOf: 'IntrinsicMoment'. ].
	characterisations ifEmpty: [ ^ false ].
	ancestorsAndSelf := Set new.
	aIncludeBoolean ifTrue: [ ancestorsAndSelf addAll: (OntoUMLModelQuery getAncestorsFor: aElement). ].
	ancestorsAndSelf add: aElement.
	^ characterisations
		anySatisfy: [ :characterisation | ancestorsAndSelf includes: characterisation memberEnds first type ].
]

{ #category : 'verification' }
OPOntoUMLUndefPhaseAntipatternRule >> attributesExistFor: aClass [
	^ aClass ownedAttributes isNotNil and: aClass ownedAttributes isNotEmpty.
]

{ #category : 'verification' }
OPOntoUMLUndefPhaseAntipatternRule >> createVerificationMessageFor: aVerifiedPhase [

	^ self warningFor: aVerifiedPhase text: (String streamContents: [ :stream |
			   stream << 'Parents of ' << aVerifiedPhase name << ' phase don''t have any attributes or qualities.' ])
]

{ #category : 'validating' }
OPOntoUMLUndefPhaseAntipatternRule >> validateObject: aVerifiedGeneralizationSet inModel: aVerifiedModel [
	(self verifyGeneralFor: aVerifiedGeneralizationSet withModel: aVerifiedModel) ifTrue: [ ^{}. ].
	(self verifyPhasesIn: aVerifiedGeneralizationSet withModel: aVerifiedModel) ifTrue: [ ^{}. ].
	^ aVerifiedGeneralizationSet generalizations collect: [ :generalization | self createVerificationMessageFor: generalization specific. ].
]

{ #category : 'verification' }
OPOntoUMLUndefPhaseAntipatternRule >> verifyGeneralFor: aVerifiedGeneralizationSet withModel: aVerifiedModel [
	^ (self attributesExistFor: aVerifiedGeneralizationSet generalizations first general) 
			or: [ self aspectsExistFor: aVerifiedGeneralizationSet generalizations first general inModel: aVerifiedModel. ].
]

{ #category : 'verification' }
OPOntoUMLUndefPhaseAntipatternRule >> verifyPhase: aVerifiedPhase withModel: aVerifiedModel [
"Checks if phase has at least one attribute or aspect."
	^ (self attributesExistFor: aVerifiedPhase) or: [ self aspectsExistFor: aVerifiedPhase inModel: aVerifiedModel includeAncestors: false. ]. 
]

{ #category : 'verification' }
OPOntoUMLUndefPhaseAntipatternRule >> verifyPhasesIn: aVerifiedGenSet withModel: aVerifiedModel [
	"Checks if all phases in the generalization set have either attribute or aspect connected to them."

	| results |
	results := aVerifiedGenSet generalizations collect: [ :generalization |
		           self verifyPhase: generalization specific withModel: aVerifiedModel ].
	(results size = 1 and: [ results first not ]) ifTrue: [ ^ false ].
	^ (results reject: [ :result | result ]) size <= 1
]
