"
I represent tests for GSRigAntipatternVerification.
"
Class {
	#name : 'OPOntoUMLGSRigAntipatternRuleTest',
	#superclass : 'OPOntoUMLAbstractValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Rules'
}

{ #category : 'constants' }
OPOntoUMLGSRigAntipatternRuleTest >> getTestedClass [
	^ OPOntoUMLGSRigAntipatternRule.
]

{ #category : 'constants' }
OPOntoUMLGSRigAntipatternRuleTest >> getVerifiedClass [
 ^ OPUMLGeneralizationSet.
]

{ #category : 'tests' }
OPOntoUMLGSRigAntipatternRuleTest >> testCanVerify [
	self canVerifyTest. 
]

{ #category : 'tests' }
OPOntoUMLGSRigAntipatternRuleTest >> testIncludesAntiRigidSubtype [

	| roleMixin kind mixin genSet |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	mixin := self createClass: 'mixin' withStereotype: OntoUMLMixin.
	roleMixin := self createClass: 'roleMixin' withStereotype: OntoUMLRole.
	genSet := OPUMLGeneralizationSet new.
	genSet generalizations: { (self createGeneralizationFor: mixin withSpecific: kind) }.
	self
		deny: (self getTestedClass new includesAntiRigidSubtype: genSet)
		description: 'Generalization set with only rigid subtype must not report anti-rigid subtype'.
	genSet generalizations: {
			(self createGeneralizationFor: mixin withSpecific: roleMixin).
			(self createGeneralizationFor: mixin withSpecific: kind) }.
	self
		assert: (self getTestedClass new includesAntiRigidSubtype: genSet)
		description: 'Generalization set with role subtype must report anti-rigid subtype'
]

{ #category : 'tests' }
OPOntoUMLGSRigAntipatternRuleTest >> testIncludesRigidSubtype [

	| role subkindA kind genSet |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	subkindA := self createClass: 'subkindA' withStereotype: OntoUMLSubKind.
	role := self createClass: 'role' withStereotype: OntoUMLRole.
	genSet := OPUMLGeneralizationSet new.
	genSet generalizations: { (self createGeneralizationFor: kind withSpecific: role) }.
	self
		deny: (self getTestedClass new includesRigidSubtype: genSet)
		description: 'Generalization set with only anti-rigid subtype must not report rigid subtype'.
	genSet generalizations: {
			(self createGeneralizationFor: kind withSpecific: role).
			(self createGeneralizationFor: kind withSpecific: subkindA) }.
	self
		assert: (self getTestedClass new includesRigidSubtype: genSet)
		description: 'Generalization set with subkind subtype must report rigid subtype'
]

{ #category : 'tests' }
OPOntoUMLGSRigAntipatternRuleTest >> testInvalidModel [

	| kind subkind role genA genB genSet model result |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	subkind := self createClass: 'subkind' withStereotype: OntoUMLSubKind.
	role := self createClass: 'role' withStereotype: OntoUMLRole.
	genA := self createGeneralizationFor: kind withSpecific: subkind.
	genB := self createGeneralizationFor: kind withSpecific: role.
	genSet := OPUMLGeneralizationSet new.
	genSet name: 'genSet'.
	genSet generalizations: {
			genA.
			genB }.
	model := {
		         kind.
		         subkind.
		         role.
		         genA.
		         genB.
		         genSet }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: genSet inModel: model).
	self assert: result messages size equals: 2.
	self assertCollection: (result messages collect: #objectReference) hasSameElements: {
			genA.
			genB }.
	result messages do: [ :message |
			self assert: message class identicalTo: OPValidationWarning.
			self assert: message rule class identicalTo: OPOntoUMLGSRigAntipatternRule.
			self
				assert: message messageText
				equals: 'Generalization set genSet contains rigid subtype that has both rigid and anti-rigid subtype.'.
			self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/GSRig/index.html' ]
]

{ #category : 'tests' }
OPOntoUMLGSRigAntipatternRuleTest >> testInvalidModelWithUnnamedGeneralizationSet [

	| kind subkind role firstGeneralization secondGeneralization generalizationSet model result |
	kind := self createClass: 'Kind' withStereotype: OntoUMLKind.
	subkind := self createClass: 'SubKind' withStereotype: OntoUMLSubKind.
	role := self createClass: 'Role' withStereotype: OntoUMLRole.
	firstGeneralization := self createGeneralizationFor: kind withSpecific: subkind.
	secondGeneralization := self createGeneralizationFor: kind withSpecific: role.
	generalizationSet := OPUMLGeneralizationSet new.
	generalizationSet generalizations: {
			firstGeneralization.
			secondGeneralization }.
	model := {
		         kind.
		         subkind.
		         role.
		         firstGeneralization.
		         secondGeneralization.
		         generalizationSet }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: generalizationSet inModel: model).
	self assert: result messages size equals: 2.
	result messages do: [ :message |
			self
				assert: message messageText
				equals: 'Generalization set unnamed contains rigid subtype that has both rigid and anti-rigid subtype.' ]
]

{ #category : 'tests' }
OPOntoUMLGSRigAntipatternRuleTest >> testIsSupertypeRigid [

	| role subkindA subkindB kind genSet |
	kind := self createClass: 'kind' withStereotype: OntoUMLKind.
	subkindA := self createClass: 'subkindA' withStereotype: OntoUMLSubKind.
	subkindB := self createClass: 'subkindB' withStereotype: OntoUMLSubKind.
	role := self createClass: 'role' withStereotype: OntoUMLRole.
	genSet := OPUMLGeneralizationSet new.
	genSet generalizations: {
			(self createGeneralizationFor: kind withSpecific: subkindA).
			(self createGeneralizationFor: kind withSpecific: subkindB) }.
	self
		assert: (self getTestedClass new isSupertypeRigid: genSet)
		description: 'Generalization set with rigid kind supertype must be rigid'.
	genSet generalizations: {
			(self createGeneralizationFor: kind withSpecific: subkindA).
			(self createGeneralizationFor: role withSpecific: subkindB) }.
	self
		deny: (self getTestedClass new isSupertypeRigid: genSet)
		description: 'Generalization set with mixed anti-rigid role supertype must not be rigid'
]

{ #category : 'tests' }
OPOntoUMLGSRigAntipatternRuleTest >> testValidModel [

	| mixin subkind role genA genB genSet model result |
	mixin := self createClass: 'mixin' withStereotype: OntoUMLMixin.
	subkind := self createClass: 'subkind' withStereotype: OntoUMLSubKind.
	role := self createClass: 'role' withStereotype: OntoUMLRole.
	genA := self createGeneralizationFor: mixin withSpecific: subkind.
	genB := self createGeneralizationFor: mixin withSpecific: role.
	genSet := OPUMLGeneralizationSet new.
	genSet name: 'genSet'.
	genSet generalizations: {
			genA.
			genB }.
	model := {
		         mixin.
		         subkind.
		         role.
		         genA.
		         genB.
		         genSet }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: genSet inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLGSRigAntipatternRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLGSRigAntipatternRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
