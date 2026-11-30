"
Tests OntoUML flat element extraction, validator suite configuration, settings registration, and end-to-end model validation.
"
Class {
	#name : 'OPOntoUMLValidatorTest',
	#superclass : 'TestCase',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Validators',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Validators'
}

{ #category : 'running' }
OPOntoUMLValidatorTest >> tearDown [

	OPValidationSettings resetDefault.
	super tearDown
]

{ #category : 'tests' }
OPOntoUMLValidatorTest >> testAllRulesForVerificationsAndAntipatterns [

	| verificationRules antipatternRules |
	verificationRules := OPOntoUMLValidator forVerifications allRules.
	antipatternRules := OPOntoUMLValidator forAntipatterns allRules.
	self assertCollection: verificationRules hasSameElements: {
			OPOntoUMLAllowedSubtypesRule.
			OPOntoUMLAllowedSupertypesRule.
			OPOntoUMLCharacterizedRule.
			OPOntoUMLIdentityRequiredRule.
			OPOntoUMLPartOfGeneralizationSetRule.
			OPOntoUMLRelationDependencyRule.
			OPOntoUMLRelationSourceRule.
			OPOntoUMLRelationTargetRule.
			OPOntoUMLRelatorMediationDependencyRule }.
	self assertCollection: antipatternRules hasSameElements: {
			OPOntoUMLBinOverAntipatternRule.
			OPOntoUMLDecIntAntipatternRule.
			OPOntoUMLDepPhaseAntipatternRule.
			OPOntoUMLFreeRoleAntipatternRule.
			OPOntoUMLGSRigAntipatternRule.
			OPOntoUMLHetCollAntipatternRule.
			OPOntoUMLHomoFuncAntipatternRule.
			OPOntoUMLImpAbsAntipatternRule.
			OPOntoUMLMixIdenAntipatternRule.
			OPOntoUMLMixRigAntipatternRule.
			OPOntoUMLMultDepAntipatternRule.
			OPOntoUMLPartOverAntipatternRule.
			OPOntoUMLRelCompAntipatternRule.
			OPOntoUMLRelOverAntipatternRule.
			OPOntoUMLRelRigAntipatternRule.
			OPOntoUMLRelSpecAntipatternRule.
			OPOntoUMLRepRelAntipatternRule.
			OPOntoUMLUndefFormalAntipatternRule.
			OPOntoUMLUndefPhaseAntipatternRule.
			OPOntoUMLWholeOverAntipatternRule }
]

{ #category : 'tests' }
OPOntoUMLValidatorTest >> testExampleBloodDonationPassesVerificationsAndAntipatterns [

	| model verifyResults antipatternResults classStereotypes associationStereotypes |
	model := OntoUMLExamples exampleBloodDonation.
	verifyResults := OPOntoUMLValidator forVerifications validate: model.
	antipatternResults := OPOntoUMLValidator forAntipatterns validate: model.
	self assertEmpty: verifyResults messages.
	self assertEmpty: antipatternResults messages.
	classStereotypes := (model packagedElements
		                     select: [ :each | each isKindOf: OPUMLClass ]
		                     thenCollect: [ :each | OntoUMLModelQuery getStereotypeClass: each ]) asSet.
	self assertCollection: classStereotypes includesAll: {
			OntoUMLCategory.
			OntoUMLMixin.
			OntoUMLRoleMixin.
			OntoUMLPhaseMixin.
			OntoUMLKind.
			OntoUMLSubKind.
			OntoUMLPhase.
			OntoUMLRole.
			OntoUMLCollective.
			OntoUMLQuantity.
			OntoUMLRelator.
			OntoUMLMode.
			OntoUMLQuality }.
	associationStereotypes := (model packagedElements
		                           select: [ :each | each isKindOf: OPUMLAssociation ]
		                           thenCollect: [ :each | OntoUMLModelQuery getStereotypeClass: each ]) asSet.
	self assertCollection: associationStereotypes includesAll: {
			OntoUMLMediation.
			OntoUMLMaterial.
			OntoUMLCharacterization.
			OntoUMLMemberOf.
			OntoUMLSubCollectionOf.
			OntoUMLSubQuantityOf.
			OntoUMLContainment.
			OntoUMLComponentOf.
			OntoUMLDomainFormal }
]

{ #category : 'tests' }
OPOntoUMLValidatorTest >> testExampleRoleMixinPatternPassesVerificationsAndAntipatterns [

	| model verifyResults antipatternResults |
	model := OntoUMLExamples exampleRoleMixinPattern1.
	verifyResults := OPOntoUMLValidator forVerifications validate: model.
	antipatternResults := OPOntoUMLValidator forAntipatterns validate: model.
	self assertEmpty: verifyResults messages.
	self assertEmpty: antipatternResults messages
]

{ #category : 'tests' }
OPOntoUMLValidatorTest >> testForVerificationsAndForAntipatternsTitlesAndCategories [

	| verificationValidator antipatternValidator |
	verificationValidator := OPOntoUMLValidator forVerifications.
	antipatternValidator := OPOntoUMLValidator forAntipatterns.
	self assert: verificationValidator ruleCategory equals: #verification.
	self assert: verificationValidator title equals: 'OntoUML Verifications'.
	self assert: antipatternValidator ruleCategory equals: #antipattern.
	self assert: antipatternValidator title equals: 'OntoUML Anti-patterns'.
	self deny: verificationValidator validatesModelRoot description: 'OntoUML validator should skip root package validation'
]

{ #category : 'tests' }
OPOntoUMLValidatorTest >> testSettingsOnRegistersVerificationsAndAntipatternsGroups [

	| builder verificationGroup antipatternGroup |
	builder := SettingTreeBuilder new.
	OPOntoUMLValidator settingsOn: builder.
	verificationGroup := builder nodeList detect: [ :each | each name = #ontoumlVerifications ].
	antipatternGroup := builder nodeList detect: [ :each | each name = #ontoumlAntipatterns ].
	self assert: verificationGroup parentName equals: #openponk.
	self assert: verificationGroup settingDeclaration label equals: 'OntoUML Verifications'.
	self assert: verificationGroup settingDeclaration order equals: 240.
	self assert: antipatternGroup parentName equals: #openponk.
	self assert: antipatternGroup settingDeclaration label equals: 'OntoUML Anti-patterns'.
	self assert: antipatternGroup settingDeclaration order equals: 250
]

{ #category : 'tests' }
OPOntoUMLValidatorTest >> testSpecSettingsPresentersToggleVerificationsAndAntipatterns [

	| builder verificationNode antipatternNode verificationPresenter antipatternPresenter |
	builder := SettingTreeBuilder new.
	OPOntoUMLValidator settingsOn: builder.
	verificationNode := builder nodeList detect: [ :each | each name = #validationRule_OPOntoUMLRelationDependencyRule ].
	antipatternNode := builder nodeList detect: [ :each | each name = #validationRule_OPOntoUMLImpAbsAntipatternRule ].
	self assert: verificationNode settingDeclaration target identicalTo: OPOntoUMLRelationDependencyRule.
	self assert: verificationNode settingDeclaration label equals: 'RoleMediationDependency'.
	self assert: antipatternNode settingDeclaration target identicalTo: OPOntoUMLImpAbsAntipatternRule.
	self assert: antipatternNode settingDeclaration label equals: 'ImpAbs'.
	verificationPresenter := (StSettingNode new
		                          declaration: verificationNode settingDeclaration;
		                          yourself) asPresenterOn: StSettingDetailPresenter new.
	verificationPresenter build.
	verificationPresenter value: false.
	self deny: OPOntoUMLRelationDependencyRule isEnabled description: 'Toggling Spec verification presenter should disable rule'.
	verificationPresenter value: true.
	self assert: OPOntoUMLRelationDependencyRule isEnabled description: 'Toggling Spec verification presenter should re-enable rule'.
	antipatternPresenter := (StSettingNode new
		                         declaration: antipatternNode settingDeclaration;
		                         yourself) asPresenterOn: StSettingDetailPresenter new.
	antipatternPresenter build.
	antipatternPresenter value: false.
	self deny: OPOntoUMLImpAbsAntipatternRule isEnabled description: 'Toggling Spec antipattern presenter should disable rule'.
	antipatternPresenter value: true.
	self assert: OPOntoUMLImpAbsAntipatternRule isEnabled description: 'Toggling Spec antipattern presenter should re-enable rule'
]

{ #category : 'tests' }
OPOntoUMLValidatorTest >> testValidateAntipatternsAndRespectsDisabledRule [

	| firstKind secondKind formal model validator enabledResults disabledResults |
	firstKind := OPUMLClass new
		             name: 'Person';
		             applyStereotype: OntoUMLKind new.
	secondKind := OPUMLClass new
		              name: 'Car';
		              applyStereotype: OntoUMLKind new.
	formal := OPUMLAssociation new.
	OPUMLProperty new
		name: '';
		lowerValue: (OPUMLLiteralInteger new value: 1);
		upperValue: (OPUMLLiteralUnlimitedNatural new value: 1);
		owningAssociation: formal;
		type: firstKind.
	OPUMLProperty new
		name: '';
		lowerValue: (OPUMLLiteralInteger new value: 1);
		upperValue: (OPUMLLiteralUnlimitedNatural new value: 1);
		owningAssociation: formal;
		type: secondKind.
	formal memberEnds addAll: formal ownedEnds.
	formal applyStereotype: OntoUMLDomainFormal new.
	model := OPUMLPackage new.
	model packagedElements addAll: {
			firstKind.
			secondKind.
			formal }.
	validator := OPOntoUMLValidator forAntipatterns.
	enabledResults := validator validate: model.
	self
		assert: (enabledResults hasWarningsFor: formal)
		description: 'Enabled UndefFormal rule should report warning on DomainFormal between Kinds without attributes'.
	OPOntoUMLUndefFormalAntipatternRule isEnabled: false.
	disabledResults := validator validate: model.
	self deny: (disabledResults hasWarningsFor: formal) description: 'Disabled UndefFormal rule must be skipped'
]

{ #category : 'tests' }
OPOntoUMLValidatorTest >> testValidateVerificationsAndRespectsDisabledRule [

	| kind subkind model validator enabledResults disabledResults |
	kind := OPUMLClass new applyStereotype: OntoUMLKind new.
	subkind := OPUMLClass new applyStereotype: OntoUMLSubKind new.
	model := OPUMLPackage new.
	model packagedElements addAll: {
			kind.
			subkind }.
	validator := OPOntoUMLValidator forVerifications.
	enabledResults := validator validate: model.
	self assert: enabledResults class identicalTo: OPValidationResults.
	self deny: (enabledResults hasErrorsFor: kind) description: 'Kind should have no verification errors'.
	self assert: (enabledResults hasErrorsFor: subkind) description: 'SubKind without supertype should produce verification error'.
	OPOntoUMLIdentityRequiredRule isEnabled: false.
	disabledResults := validator validate: model.
	self deny: (disabledResults hasErrorsFor: subkind) description: 'Disabled IdentityRequired rule must be skipped'
]

{ #category : 'tests' }
OPOntoUMLValidatorTest >> testValidatedObjectsInAndModelContextExtractFlatOntoUmlElements [

	| model kind subkind association generalization generalizationSet note validator validatedObjects |
	kind := OPUMLClass new applyStereotype: OntoUMLKind new.
	subkind := OPUMLClass new applyStereotype: OntoUMLSubKind new.
	generalization := OPUMLGeneralization new
		                  general: kind;
		                  specific: subkind;
		                  yourself.
	generalizationSet := OPUMLGeneralizationSet new
		                     generalizations: { generalization };
		                     yourself.
	association := OPUMLAssociation new.
	note := OPUMLNode new.
	model := OPUMLPackage new.
	model packagedElements addAll: {
			kind.
			subkind.
			association.
			generalizationSet.
			note }.
	validator := OPOntoUMLValidator forVerifications.
	validatedObjects := validator validatedObjectsIn: model.
	self assertCollection: validatedObjects hasSameElements: {
			kind.
			subkind.
			association.
			generalization.
			generalizationSet }.
	self assertCollection: (validator modelContextFor: model) hasSameElements: validatedObjects
]
