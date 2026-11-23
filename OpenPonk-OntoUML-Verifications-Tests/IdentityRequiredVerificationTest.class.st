"
I represent tests for IdentityRequiredVerification.
"
Class {
	#name : 'IdentityRequiredVerificationTest',
	#superclass : 'StereotypeVerificationTest',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Verification-Classes',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Verification-Classes'
}

{ #category : 'constants' }
IdentityRequiredVerificationTest >> getTestedClass [
	^ IdentityRequiredVerification.
]

{ #category : 'constants' }
IdentityRequiredVerificationTest >> getVerifiedClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
IdentityRequiredVerificationTest >> getVerifiedStereotypes [
	^ {OntoUMLSubKind. OntoUMLPhase. OntoUMLRole.}.
]

{ #category : 'tests' }
IdentityRequiredVerificationTest >> testCanVerify [
	self canVerifyTest.
]

{ #category : 'tests' }
IdentityRequiredVerificationTest >> testCountIdentitySourcesFromModelWithAccumulator [
	| kind kind2 role model gen1 gen2 |
	kind := OPUMLClass new applyStereotype: OntoUMLKind new.
	kind2 := OPUMLClass new applyStereotype: OntoUMLKind new.
	role := OPUMLClass new applyStereotype: OntoUMLRole new.
	gen1 := OPUMLGeneralization new.
	gen2 := OPUMLGeneralization new.
	gen1 general: kind; specific: role.
	gen2 general: kind2; specific: role.
	model := { kind. kind2. role. gen1. gen2. }.	
	self assert: (self getTestedClass basicNew countIdentitySources: role fromModel: model withAccumulator: Set new) equals: 2.
]

{ #category : 'tests' }
IdentityRequiredVerificationTest >> testGetSuperClassesFromModel [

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
	self assertCollection: (self getTestedClass basicNew getSuperClasses: role fromModel: model) hasSameElements: { subkind }
]

{ #category : 'tests' }
IdentityRequiredVerificationTest >> testHasIdentity [

	| kind subkind |
	kind := OntoUMLKind new.
	subkind := OntoUMLSubKind new.
	self assert: (self getTestedClass basicNew hasIdentity: kind) description: 'Kind stereotype must provide identity'.
	self deny: (self getTestedClass basicNew hasIdentity: subkind) description: 'SubKind stereotype must not provide identity'
]

{ #category : 'tests' }
IdentityRequiredVerificationTest >> testIdentityProviders [

	self assertCollection: self getTestedClass identityProviders hasSameElements: {
			OntoUMLKind.
			OntoUMLCollective.
			OntoUMLQuantity.
			OntoUMLRelator.
			OntoUMLMode.
			OntoUMLQuality }
]

{ #category : 'tests' }
IdentityRequiredVerificationTest >> testInvalidModel [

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
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: subkind withModel: model).
	self assert: result results size equals: 1.
	message := result results anyOne.
	self assert: message class identicalTo: VerificationMessageError.
	self assert: message objectReference identicalTo: subkind.
	self assert: message verification class identicalTo: IdentityRequiredVerification.
	self assert: message messageText equals: 'OntoUMLSubKind has no identity.'.
	self assert: message documentationReference equals: 'https://ontouml.readthedocs.io/en/latest/classes/sortals/subkind/index.html'
]

{ #category : 'tests' }
IdentityRequiredVerificationTest >> testInvalidModelWithGeneralizationLoop [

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
		assert: (IdentityRequiredVerification basicNew countIdentitySources: subKindA fromModel: model withAccumulator: Set new)
		equals: Float negativeInfinity.
	result := VerificationResults new.
	result addResults: (IdentityRequiredVerification verify: subKindA withModel: model).
	self assert: result results size equals: 1.
	message := result results anyOne.
	self assert: message class identicalTo: VerificationMessageError.
	self assert: message objectReference identicalTo: subKindA.
	self assert: message verification class identicalTo: IdentityRequiredVerification.
	self assert: message messageText equals: 'OntoUMLSubKind has loop in generalisation structure.'
]

{ #category : 'tests' }
IdentityRequiredVerificationTest >> testInvalidModelWithMultipleIdentitySources [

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
	result := VerificationResults new.
	result addResults: (IdentityRequiredVerification verify: role withModel: model).
	self assert: result results size equals: 1.
	message := result results anyOne.
	self assert: message class identicalTo: VerificationMessageError.
	self assert: message objectReference identicalTo: role.
	self assert: message verification class identicalTo: IdentityRequiredVerification.
	self assert: message messageText equals: 'OntoUMLRole has multiple identity sources.'
]

{ #category : 'tests' }
IdentityRequiredVerificationTest >> testNew [
	self newTest.
]

{ #category : 'tests' }
IdentityRequiredVerificationTest >> testValidModel [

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
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: subkind withModel: model).
	self assertEmpty: result results
]

{ #category : 'tests' }
IdentityRequiredVerificationTest >> testValidModelWithDiamondGeneralizationToNonSortal [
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
	result := VerificationResults new.
	result addResults: (self getTestedClass verify: role withModel: model).
	self assertEmpty: result results
]

{ #category : 'tests' }
IdentityRequiredVerificationTest >> testValidModelWithDiamondGeneralizationToSameKind [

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
		assert: (IdentityRequiredVerification basicNew countIdentitySources: role fromModel: model withAccumulator: Set new)
		equals: 1.
	result := VerificationResults new.
	result addResults: (IdentityRequiredVerification verify: role withModel: model).
	self assertEmpty: result results
]

{ #category : 'tests' }
IdentityRequiredVerificationTest >> testVerifiedClass [
	self verifiedClassTest.
]

{ #category : 'tests' }
IdentityRequiredVerificationTest >> testVerifiedStereotypes [
	super testVerifiedStereotypes.
]

{ #category : 'tests' }
IdentityRequiredVerificationTest >> testVerifyObjectWithModel [
	self testInvalidModel.
	self testValidModel.
]

{ #category : 'tests' }
IdentityRequiredVerificationTest >> testVerifyWithModel [
	self testInvalidModel.
	self testValidModel.
]
