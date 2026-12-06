"
I represent tests for IdentityRequiredVerification.
"
Class {
	#name : 'OPOntoUMLIdentityRequiredRuleTest',
	#superclass : 'OPOntoUMLAbstractStereotypeValidationRuleTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Verification-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Verification-Rules'
}

{ #category : 'constants' }
OPOntoUMLIdentityRequiredRuleTest >> getTestedClass [
	^ OPOntoUMLIdentityRequiredRule.
]

{ #category : 'constants' }
OPOntoUMLIdentityRequiredRuleTest >> getVerifiedStereotypes [
	^ {OntoUMLSubKind. OntoUMLPhase. OntoUMLRole.}.
]

{ #category : 'tests' }
OPOntoUMLIdentityRequiredRuleTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
OPOntoUMLIdentityRequiredRuleTest >> testCountIdentitySourcesFromModelWithAccumulator [
	| kind kind2 role model gen1 gen2 |
	kind := OPUMLClass new applyStereotype: OntoUMLKind new.
	kind2 := OPUMLClass new applyStereotype: OntoUMLKind new.
	role := OPUMLClass new applyStereotype: OntoUMLRole new.
	gen1 := OPUMLGeneralization new.
	gen2 := OPUMLGeneralization new.
	gen1 general: kind; specific: role.
	gen2 general: kind2; specific: role.
	model := { kind. kind2. role. gen1. gen2. }.	
	self assert: (self getTestedClass new countIdentitySources: role fromModel: model withAccumulator: Set new) equals: 2.
]

{ #category : 'tests' }
OPOntoUMLIdentityRequiredRuleTest >> testGetSuperClassesFromModel [

	| kind subkind role model gen1 gen2 |
	kind := OPUMLClass new applyStereotype: OntoUMLKind new.
	subkind := OPUMLClass new applyStereotype: OntoUMLSubKind new.
	role := OPUMLClass new applyStereotype: OntoUMLRole new.
	gen1 := OPUMLGeneralization new.
	gen2 := OPUMLGeneralization new.
	gen1
		general: kind;
		specific: subkind.
	gen2
		general: subkind;
		specific: role.
	model := {
		         kind.
		         subkind.
		         role.
		         gen1.
		         gen2 }.
	self assertCollection: (self getTestedClass new directSuperclassesOf: role inModel: model) hasSameElements: { subkind }
]

{ #category : 'tests' }
OPOntoUMLIdentityRequiredRuleTest >> testHasIdentity [

	| kind subkind |
	kind := OntoUMLKind new.
	subkind := OntoUMLSubKind new.
	self assert: (self getTestedClass new hasIdentity: kind) description: 'Kind stereotype must provide identity'.
	self deny: (self getTestedClass new hasIdentity: subkind) description: 'SubKind stereotype must not provide identity'
]

{ #category : 'tests' }
OPOntoUMLIdentityRequiredRuleTest >> testIdentityProviders [

	self assertCollection: self getTestedClass identityProviders hasSameElements: {
			OntoUMLKind.
			OntoUMLCollective.
			OntoUMLQuantity.
			OntoUMLRelator.
			OntoUMLMode.
			OntoUMLQuality }
]

{ #category : 'tests' }
OPOntoUMLIdentityRequiredRuleTest >> testInvalidModel [

	| kind subkind generalization model result message |
	kind := OPUMLClass new.
	kind applyStereotype: OntoUMLKind new.
	subkind := OPUMLClass new.
	subkind applyStereotype: OntoUMLSubKind new.
	generalization := OPUMLGeneralization new.
	generalization general: subkind.
	generalization specific: kind.
	model := {
		         kind.
		         subkind.
		         generalization }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: subkind inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationError.
	self assert: message objectReference identicalTo: subkind.
	self assert: message rule class identicalTo: OPOntoUMLIdentityRequiredRule.
	self assert: message messageText equals: 'OntoUMLSubKind has no identity.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/classes/sortals/subkind/index.html'
]

{ #category : 'tests' }
OPOntoUMLIdentityRequiredRuleTest >> testInvalidModelWithGeneralizationLoop [

	| subKindA subKindB gen1 gen2 model result message |
	subKindA := self createClass: 'SubKindA' withStereotype: OntoUMLSubKind.
	subKindB := self createClass: 'SubKindB' withStereotype: OntoUMLSubKind.
	gen1 := self createGeneralizationFor: subKindB withSpecific: subKindA.
	gen2 := self createGeneralizationFor: subKindA withSpecific: subKindB.
	model := {
		         subKindA.
		         subKindB.
		         gen1.
		         gen2 }.
	self
		assert: (OPOntoUMLIdentityRequiredRule new countIdentitySources: subKindA fromModel: model withAccumulator: Set new)
		equals: Float negativeInfinity.
	result := OPValidationResults new.
	result addResults: (OPOntoUMLIdentityRequiredRule validate: subKindA inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationError.
	self assert: message objectReference identicalTo: subKindA.
	self assert: message rule class identicalTo: OPOntoUMLIdentityRequiredRule.
	self assert: message messageText equals: 'OntoUMLSubKind has loop in generalisation structure.'
]

{ #category : 'tests' }
OPOntoUMLIdentityRequiredRuleTest >> testInvalidModelWithMultipleIdentitySources [

	| kind1 kind2 role gen1 gen2 model result message |
	kind1 := self createClass: 'Person' withStereotype: OntoUMLKind.
	kind2 := self createClass: 'Organization' withStereotype: OntoUMLKind.
	role := self createClass: 'Customer' withStereotype: OntoUMLRole.
	gen1 := self createGeneralizationFor: kind1 withSpecific: role.
	gen2 := self createGeneralizationFor: kind2 withSpecific: role.
	model := {
		         kind1.
		         kind2.
		         role.
		         gen1.
		         gen2 }.
	result := OPValidationResults new.
	result addResults: (OPOntoUMLIdentityRequiredRule validate: role inModel: model).
	self assert: result messages size equals: 1.
	message := result messages anyOne.
	self assert: message class identicalTo: OPValidationError.
	self assert: message objectReference identicalTo: role.
	self assert: message rule class identicalTo: OPOntoUMLIdentityRequiredRule.
	self assert: message messageText equals: 'OntoUMLRole has multiple identity sources.'
]

{ #category : 'tests' }
OPOntoUMLIdentityRequiredRuleTest >> testValidModel [

	| kind subkind generalization model result |
	kind := OPUMLClass new.
	kind applyStereotype: OntoUMLKind new.
	subkind := OPUMLClass new.
	subkind applyStereotype: OntoUMLSubKind new.
	generalization := OPUMLGeneralization new.
	generalization general: kind.
	generalization specific: subkind.
	model := {
		         kind.
		         subkind.
		         generalization }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: subkind inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLIdentityRequiredRuleTest >> testValidModelWithDiamondGeneralizationToNonSortal [
	| kind phase phaseMixin roleMixin role genPhaseKind genRolePhase genRoleRoleMixin genPhaseMixin1 genPhaseMixin2 model result |
	kind := OPUMLClass new name: 'Person'; applyStereotype: OntoUMLKind new.
	phase := OPUMLClass new name: 'HealthyPerson'; applyStereotype: OntoUMLPhase new.
	phaseMixin := OPUMLClass new name: 'EligibleEntity'; applyStereotype: OntoUMLPhaseMixin new.
	roleMixin := OPUMLClass new name: 'ClinicalClient'; applyStereotype: OntoUMLRoleMixin new.
	role := OPUMLClass new name: 'BloodDonor'; applyStereotype: OntoUMLRole new.
	genPhaseKind := OPUMLGeneralization new general: kind; specific: phase.
	genRolePhase := OPUMLGeneralization new general: phase; specific: role.
	genRoleRoleMixin := OPUMLGeneralization new general: roleMixin; specific: role.
	genPhaseMixin1 := OPUMLGeneralization new general: phaseMixin; specific: phase.
	genPhaseMixin2 := OPUMLGeneralization new general: phaseMixin; specific: roleMixin.
	model := { kind . phase . phaseMixin . roleMixin . role . genPhaseKind . genRolePhase . genRoleRoleMixin . genPhaseMixin1 . genPhaseMixin2 }.
	result := OPValidationResults new.
	result addResults: (self getTestedClass validate: role inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLIdentityRequiredRuleTest >> testValidModelWithDiamondGeneralizationToSameKind [

	| personKind maleSubKind citizenSubKind role genMale genCitizen genRoleMale genRoleCitizen model result |
	personKind := self createClass: 'Person' withStereotype: OntoUMLKind.
	maleSubKind := self createClass: 'Male' withStereotype: OntoUMLSubKind.
	citizenSubKind := self createClass: 'Citizen' withStereotype: OntoUMLSubKind.
	role := self createClass: 'Voter' withStereotype: OntoUMLRole.
	genMale := self createGeneralizationFor: personKind withSpecific: maleSubKind.
	genCitizen := self createGeneralizationFor: personKind withSpecific: citizenSubKind.
	genRoleMale := self createGeneralizationFor: maleSubKind withSpecific: role.
	genRoleCitizen := self createGeneralizationFor: citizenSubKind withSpecific: role.
	model := {
		         personKind.
		         maleSubKind.
		         citizenSubKind.
		         role.
		         genMale.
		         genCitizen.
		         genRoleMale.
		         genRoleCitizen }.
	self
		assert: (OPOntoUMLIdentityRequiredRule new countIdentitySources: role fromModel: model withAccumulator: Set new)
		equals: 1.
	result := OPValidationResults new.
	result addResults: (OPOntoUMLIdentityRequiredRule validate: role inModel: model).
	self assertEmpty: result messages
]

{ #category : 'tests' }
OPOntoUMLIdentityRequiredRuleTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
OPOntoUMLIdentityRequiredRuleTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]

{ #category : 'tests' }
OPOntoUMLIdentityRequiredRuleTest >> testVerifyWithModel [
	self testInvalidModel.
	self testValidModel.
]
