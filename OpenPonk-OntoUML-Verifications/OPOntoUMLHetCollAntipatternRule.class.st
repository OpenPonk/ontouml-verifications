"
I am verification for HetColl anti-pattern. 

Overriden methods: verifiedClass, verifiedSterotypes, verifyObject:withModel:

Documentation for HetColl anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForHetColl.
"
Class {
	#name : 'OPOntoUMLHetCollAntipatternRule',
	#superclass : 'OPOntoUMLStereotypeValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLHetCollAntipatternRule class >> abbreviation [
	^ 'HetColl'.
]

{ #category : 'accessing' }
OPOntoUMLHetCollAntipatternRule class >> ruleCategory [

	^ #antipattern
]

{ #category : 'accessing' }
OPOntoUMLHetCollAntipatternRule class >> targetClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
OPOntoUMLHetCollAntipatternRule class >> verifiedStereotypes [
	^ {OntoUMLCollective. OntoUMLSubKind. OntoUMLRole. OntoUMLPhase. OntoUMLMixin. OntoUMLRoleMixin. OntoUMLPhaseMixin. OntoUMLCategory.}.
]

{ #category : 'verification' }
OPOntoUMLHetCollAntipatternRule >> isApplicableFor: aElement in: aModel [

	| ancestors stereotype |
	stereotype := OntoUMLModelQuery getStereotypeClass: aElement.
	stereotype = OntoUMLCollective ifTrue: [ ^ true ].
	ancestors := OntoUMLModelQuery getAncestorsFor: aElement.
	({
		 OntoUMLRole.
		 OntoUMLPhase.
		 OntoUMLSubKind } includes: stereotype) ifTrue: [
		(ancestors anySatisfy: [ :ancestor | (OntoUMLModelQuery getStereotypeClass: ancestor) = OntoUMLCollective ]) ifTrue: [ ^ true ] ].
	({
		 OntoUMLRoleMixin.
		 OntoUMLMixin.
		 OntoUMLCategory.
		 OntoUMLPhaseMixin } includes: stereotype) ifTrue: [
			| sortalChildren |
			sortalChildren := (OntoUMLModelQuery getChildrenOf: aElement from: aModel) select: [ :child |
				                  OntoUMLModelQuery isStereotypeOf: child oclKindOf: 'Sortal' ].
			^ sortalChildren isNotEmpty and: [ sortalChildren allSatisfy: [ :child | self isApplicableFor: child in: aModel ] ] ].
	^ false
]

{ #category : 'validating' }
OPOntoUMLHetCollAntipatternRule >> validateObject: aVerifiedObject inModel: aVerifiedModel [

	| parts ancestorsAndSelf |
	(self isApplicableFor: aVerifiedObject in: aVerifiedModel) ifFalse: [ ^ {  } ].

	ancestorsAndSelf := OntoUMLModelQuery getAncestorsFor: aVerifiedObject.
	ancestorsAndSelf add: aVerifiedObject.

	parts := OntoUMLModelQuery
		         getAssociationsFrom: aVerifiedModel
		         withStereotype: OntoUMLMemberOf
		         filterBy: [ :memberOf | ancestorsAndSelf includes: memberOf memberEnds first type ].

	parts size > 1 ifTrue: [
			^ { (self
				   warningFor: aVerifiedObject
				   text:
				   (String streamContents: [ :stream |
					    stream << 'Collective ' << aVerifiedObject name << ' contains multiple different parts.' ])) } ].
	^ {  }
]
