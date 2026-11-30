"
I represent tests for MixIdenAntipatternVerification.
"
Class {
	#name : 'OPOntoUMLMixIdenAntipatternRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Rules'
}

{ #category : 'constants' }
OPOntoUMLMixIdenAntipatternRuleTest >> getTestedClass [
	^ OPOntoUMLMixIdenAntipatternRule.
]

{ #category : 'constants' }
OPOntoUMLMixIdenAntipatternRuleTest >> getVerifiedStereotypes [

	^ {
		  OntoUMLMixin.
		  OntoUMLRoleMixin.
		  OntoUMLCategory.
		  OntoUMLPhaseMixin }
]

{ #category : 'tests' }
OPOntoUMLMixIdenAntipatternRuleTest >> testCanVerify [
	self canVerifyTest. 
]

{ #category : 'tests' }
OPOntoUMLMixIdenAntipatternRuleTest >> testGetIdentityProviderHandlesCyclicHierarchy [

	| firstSubKind secondSubKind |
	firstSubKind := self createClass: 'FirstSubKind' withStereotype: OntoUMLSubKind.
	secondSubKind := self createClass: 'SecondSubKind' withStereotype: OntoUMLSubKind.
	self createGeneralizationFor: secondSubKind withSpecific: firstSubKind.
	self createGeneralizationFor: firstSubKind withSpecific: secondSubKind.
	self assert: (self getTestedClass new getIdentityProviderFor: firstSubKind) identicalTo: nil
]

{ #category : 'tests' }
OPOntoUMLMixIdenAntipatternRuleTest >> testInvalidModel [

	| nonsortal sortalA sortalB identityProvider genIA genIB genNA genNB model result message |
	sortalA := self createClass: 'sortalA' withStereotype: OntoUMLSubKind.
	sortalB := self createClass: 'sortalB' withStereotype: OntoUMLSubKind.
	nonsortal := self createClass: 'nonsortal' withStereotype: OntoUMLCategory.
	identityProvider := self createClass: 'identityProvider' withStereotype: OntoUMLKind.
	genIA := self createGeneralizationFor: identityProvider withSpecific: sortalA.
	genIB := self createGeneralizationFor: identityProvider withSpecific: sortalB.
	genNA := self createGeneralizationFor: nonsortal withSpecific: sortalA.
	genNB := self createGeneralizationFor: nonsortal withSpecific: sortalB.
	model := {
		         nonsortal.
		         sortalA.
		         sortalB.
		         identityProvider.
		         genIA.
		         genIB.
		         genNA.
		         genNB }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: nonsortal inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: nonsortal.
	self assert: message rule class identicalTo: OPOntoUMLMixIdenAntipatternRule.
	self assert: message messageText equals: 'nonsortal has only sortal subtypes that follow the same identity principle.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/MixIden/index.html'
]

{ #category : 'tests' }
OPOntoUMLMixIdenAntipatternRuleTest >> testInvalidModelWithMultiStepIdentityProvider [

	| roleMixin kind phase role genPhaseKind genRolePhase genRoleMixin model result message |
	roleMixin := self createClass: 'ClinicalClient' withStereotype: OntoUMLRoleMixin.
	kind := self createClass: 'Person' withStereotype: OntoUMLKind.
	phase := self createClass: 'HealthyPerson' withStereotype: OntoUMLPhase.
	role := self createClass: 'BloodDonor' withStereotype: OntoUMLRole.
	genPhaseKind := self createGeneralizationFor: kind withSpecific: phase.
	genRolePhase := self createGeneralizationFor: phase withSpecific: role.
	genRoleMixin := self createGeneralizationFor: roleMixin withSpecific: role.
	model := {
		         roleMixin.
		         kind.
		         phase.
		         role.
		         genPhaseKind.
		         genRolePhase.
		         genRoleMixin }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: roleMixin inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationWarning.
	self assert: message objectReference identicalTo: roleMixin.
	self assert: message rule class identicalTo: OPOntoUMLMixIdenAntipatternRule.
	self assert: message messageText equals: 'ClinicalClient has only sortal subtypes that follow the same identity principle.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/MixIden/index.html'
]

{ #category : 'tests' }
OPOntoUMLMixIdenAntipatternRuleTest >> testValidModel [

	| nonsortal sortalA sortalB identityProviderA identityProviderB genIA genIB genNA genNB model result |
	sortalA := self createClass: 'sortalA' withStereotype: OntoUMLSubKind.
	sortalB := self createClass: 'sortalB' withStereotype: OntoUMLSubKind.
	nonsortal := self createClass: 'nonsortal' withStereotype: OntoUMLCategory.
	identityProviderA := self createClass: 'identityProviderA' withStereotype: OntoUMLKind.
	identityProviderB := self createClass: 'identityProviderB' withStereotype: OntoUMLKind.
	genIA := self createGeneralizationFor: identityProviderA withSpecific: sortalA.
	genIB := self createGeneralizationFor: identityProviderB withSpecific: sortalB.
	genNA := self createGeneralizationFor: nonsortal withSpecific: sortalA.
	genNB := self createGeneralizationFor: nonsortal withSpecific: sortalB.
	model := {
		         nonsortal.
		         sortalA.
		         sortalB.
		         identityProviderA.
		         identityProviderB.
		         genIA.
		         genIB.
		         genNA.
		         genNB }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: nonsortal inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLMixIdenAntipatternRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLMixIdenAntipatternRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
