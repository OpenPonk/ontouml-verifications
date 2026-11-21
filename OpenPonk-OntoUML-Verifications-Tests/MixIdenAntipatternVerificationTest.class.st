"
I represent tests for MixIdenAntipatternVerification.
"
Class {
	#name : 'MixIdenAntipatternVerificationTest',
	#superclass : 'StereotypeVerificationTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Antipattern-Classes',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Antipattern-Classes'
}

{ #category : 'constants' }
MixIdenAntipatternVerificationTest >> getTestedClass [
	^ MixIdenAntipatternVerification.
]

{ #category : 'constants' }
MixIdenAntipatternVerificationTest >> getVerifiedClass [
 ^ OPUMLClass.
]

{ #category : 'constants' }
MixIdenAntipatternVerificationTest >> getVerifiedStereotypes [

	^ {
		  OntoUMLMixin.
		  OntoUMLRoleMixin.
		  OntoUMLCategory.
		  OntoUMLPhaseMixin }
]

{ #category : 'tests' }
MixIdenAntipatternVerificationTest >> testCanVerify [
	self canVerifyTest. 
]

{ #category : 'tests' }
MixIdenAntipatternVerificationTest >> testGetIdentityProviderHandlesCyclicHierarchy [

	| firstSubKind secondSubKind |
	firstSubKind := self createClass: 'FirstSubKind' withStereotype: OntoUMLSubKind.
	secondSubKind := self createClass: 'SecondSubKind' withStereotype: OntoUMLSubKind.
	self createGeneralizationFor: secondSubKind withSpecific: firstSubKind.
	self createGeneralizationFor: firstSubKind withSpecific: secondSubKind.
	self assert: (self getTestedClass basicNew getIdentityProviderFor: firstSubKind) identicalTo: nil
]

{ #category : 'tests' }
MixIdenAntipatternVerificationTest >> testInvalidModel [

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
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: nonsortal withModel: model).
	self assert: result results size equals: 1.
	message := result results anyOne.
	self assert: message class identicalTo: VerificationMessageWarning.
	self assert: message objectReference identicalTo: nonsortal.
	self assert: message verification class identicalTo: MixIdenAntipatternVerification.
	self assert: message messageText equals: 'nonsortal has only sortal subtypes that follow the same identity principle.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/MixIden/index.html'
]

{ #category : 'tests' }
MixIdenAntipatternVerificationTest >> testInvalidModelWithMultiStepIdentityProvider [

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
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: roleMixin withModel: model).
	self assert: result results size equals: 1.
	message := result results anyOne.
	self assert: message class identicalTo: VerificationMessageWarning.
	self assert: message objectReference identicalTo: roleMixin.
	self assert: message verification class identicalTo: MixIdenAntipatternVerification.
	self assert: message messageText equals: 'ClinicalClient has only sortal subtypes that follow the same identity principle.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/MixIden/index.html'
]

{ #category : 'tests' }
MixIdenAntipatternVerificationTest >> testNew [
	self newTest.
]

{ #category : 'tests' }
MixIdenAntipatternVerificationTest >> testValidModel [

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
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: nonsortal withModel: model).
	self assertEmpty: result results
]

{ #category : 'tests' }
MixIdenAntipatternVerificationTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
MixIdenAntipatternVerificationTest >> testVerifiedStereotypes [
	super testVerifiedStereotypes.
]

{ #category : 'tests' }
MixIdenAntipatternVerificationTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]
