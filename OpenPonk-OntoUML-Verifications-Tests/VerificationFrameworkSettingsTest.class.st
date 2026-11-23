"
Tests configuration persistence and preference handling for the OntoUML verification framework.
"
Class {
	#name : 'VerificationFrameworkSettingsTest',
	#superclass : 'TestCase',
	#instVars : [
		'savedSettingsInstance'
	],
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Settings',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Settings'
}

{ #category : 'running' }
VerificationFrameworkSettingsTest >> setUp [

	super setUp.
	savedSettingsInstance := VerificationFrameworkSettings instVarNamed: #settingsInstance.
	VerificationFrameworkSettings instVarNamed: #settingsInstance put: nil
]

{ #category : 'running' }
VerificationFrameworkSettingsTest >> tearDown [

	VerificationFrameworkSettings instVarNamed: #settingsInstance put: savedSettingsInstance.
	savedSettingsInstance := nil.
	super tearDown
]

{ #category : 'tests' }
VerificationFrameworkSettingsTest >> testDisabledAntipatternIsSkippedByController [

	| firstKind secondKind formal model controller enabledResults disabledResults |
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
	controller := VerificationController new.

	enabledResults := controller detectAntiPatternsIn: model.
	self
		assert: (enabledResults hasWarnings: formal)
		description: 'Enabled UndefFormalAntipatternVerification should report warning on formal association'.

	UndefFormalAntipatternVerification isEnabled: false.
	disabledResults := controller detectAntiPatternsIn: model.
	self
		deny: (disabledResults hasWarnings: formal)
		description: 'Disabled UndefFormalAntipatternVerification must be skipped by VerificationController'
]

{ #category : 'tests' }
VerificationFrameworkSettingsTest >> testDisabledVerificationIsSkippedByController [

	| subkind model controller enabledResults disabledResults |
	subkind := OPUMLClass new applyStereotype: OntoUMLSubKind new.
	model := OPUMLPackage new.
	model packagedElements add: subkind.
	controller := VerificationController new.

	enabledResults := controller verify: model.
	self
		assert: (enabledResults hasErrors: subkind)
		description: 'Enabled IdentityRequiredVerification should report missing identity provider for SubKind'.

	IdentityRequiredVerification isEnabled: false.
	disabledResults := controller verify: model.
	self
		deny: (disabledResults hasErrors: subkind)
		description: 'Disabled IdentityRequiredVerification must be skipped by VerificationController'
]

{ #category : 'tests' }
VerificationFrameworkSettingsTest >> testGetInstanceAndResetVerificationSettings [

	| firstInstance secondInstance storedSettings resetInstance |
	firstInstance := VerificationFrameworkSettings getInstance.
	secondInstance := VerificationFrameworkSettings getInstance.
	self assert: firstInstance class identicalTo: VerificationFrameworkSettings.
	self assert: secondInstance identicalTo: firstInstance.
	storedSettings := firstInstance instVarNamed: #settings.
	self
		deny: (storedSettings includesKey: Verification)
		description: 'Abstract Verification root class should not be registered in settings'.
	self
		deny: (storedSettings includesKey: StereotypeVerification)
		description: 'Abstract StereotypeVerification should not be registered in settings'.
	self
		deny: (storedSettings includesKey: RelationEndVerification)
		description: 'Abstract RelationEndVerification should not be registered in settings'.
	self
		assert: (firstInstance getSettingFor: AllowedSubtypesVerification)
		description: 'Concrete verification should be enabled by default'.
	self
		assert: (firstInstance getSettingFor: ImpAbsAntipatternVerification)
		description: 'Concrete antipattern should be enabled by default'.
	VerificationFrameworkSettings resetVerificationSettings.
	resetInstance := VerificationFrameworkSettings getInstance.
	self deny: resetInstance identicalTo: firstInstance
]

{ #category : 'tests' }
VerificationFrameworkSettingsTest >> testGetSettingFor [

	| settings |
	settings := VerificationFrameworkSettings new.
	self
		assert: (settings getSettingFor: AllowedSubtypesVerification)
		description: 'Concrete verification setting should default to true'.
	self assert: (settings getSettingFor: Object) description: 'Unconfigured setting should default to true'.
	settings setSettingFor: Object withValue: false.
	self deny: (settings getSettingFor: Object) description: 'Setting updated to false should return false'
]

{ #category : 'tests' }
VerificationFrameworkSettingsTest >> testOntoUMLAntipatternsCategoryCanBeOpenedInSpecSettings [

	| builder settingNode declaration specNode presenter |
	builder := SettingTreeBuilder new.
	VerificationFrameworkSettings verificationFrameworkSettingsGroups: builder.
	settingNode := builder nodeList detect: [ :each | each name = #accessImpAbsAntipatternVerification ].
	declaration := settingNode settingDeclaration.
	self assert: declaration target identicalTo: ImpAbsAntipatternVerification.
	self assert: declaration getSelector equals: #isEnabled.
	self assert: declaration setSelector equals: #isEnabled:.

	specNode := StSettingNode new
		            declaration: declaration;
		            yourself.
	presenter := specNode asPresenterOn: StSettingDetailPresenter new.
	presenter build.

	presenter value: false.
	self
		deny: ImpAbsAntipatternVerification isEnabled
		description: 'Toggling Spec settings presenter to false should disable the antipattern'.
	presenter value: true.
	self
		assert: ImpAbsAntipatternVerification isEnabled
		description: 'Toggling Spec settings presenter back to true should re-enable the antipattern'
]

{ #category : 'tests' }
VerificationFrameworkSettingsTest >> testOntoUMLVerificationsCategoryCanBeOpenedInSpecSettings [

	| builder settingNode declaration specNode presenter |
	builder := SettingTreeBuilder new.
	VerificationFrameworkSettings verificationFrameworkSettingsGroups: builder.
	settingNode := builder nodeList detect: [ :each | each name = #accessRelationDependencyVerification ].
	declaration := settingNode settingDeclaration.
	self assert: declaration target identicalTo: RelationDependencyVerification.
	self assert: declaration getSelector equals: #isEnabled.
	self assert: declaration setSelector equals: #isEnabled:.

	specNode := StSettingNode new
		            declaration: declaration;
		            yourself.
	presenter := specNode asPresenterOn: StSettingDetailPresenter new.
	presenter build.

	presenter value: false.
	self
		deny: RelationDependencyVerification isEnabled
		description: 'Toggling Spec settings presenter to false should disable the verification'.
	presenter value: true.
	self
		assert: RelationDependencyVerification isEnabled
		description: 'Toggling Spec settings presenter back to true should re-enable the verification'
]

{ #category : 'tests' }
VerificationFrameworkSettingsTest >> testSetSettingForWithValue [

	| settings |
	settings := VerificationFrameworkSettings new.
	self
		assert: (settings getSettingFor: AllowedSubtypesVerification)
		description: 'Concrete verification setting should default to true'.
	settings setSettingFor: AllowedSubtypesVerification withValue: false.
	self deny: (settings getSettingFor: AllowedSubtypesVerification) description: 'Setting updated to false should return false'.
	settings setSettingFor: AllowedSubtypesVerification withValue: true.
	self assert: (settings getSettingFor: AllowedSubtypesVerification) description: 'Setting updated back to true should return true'
]

{ #category : 'tests' }
VerificationFrameworkSettingsTest >> testVerificationClassIsEnabled [

	self assert: AllowedSubtypesVerification isEnabled description: 'Concrete verification should be enabled by default'.
	AllowedSubtypesVerification isEnabled: false.
	self deny: AllowedSubtypesVerification isEnabled description: 'Verification should report disabled after isEnabled: false'.
	self
		deny: (VerificationFrameworkSettings getInstance getSettingFor: AllowedSubtypesVerification)
		description: 'Framework settings instance should reflect disabled verification'.
	ImpAbsAntipatternVerification isEnabled: false.
	self deny: ImpAbsAntipatternVerification isEnabled description: 'Antipattern should report disabled after isEnabled: false'.
	ImpAbsAntipatternVerification isEnabled: true.
	self assert: ImpAbsAntipatternVerification isEnabled description: 'Antipattern should report enabled after isEnabled: true'
]

{ #category : 'tests' }
VerificationFrameworkSettingsTest >> testVerificationFrameworkSettingsGroupsDeclaresAllSettings [

	| method pragma builder nodes verificationGroup antipatternGroup verificationNodes antipatternNodes sampleDeclaration startupAction |
	method := VerificationFrameworkSettings class >> #verificationFrameworkSettingsGroups:.
	pragma := method pragmaAt: #systemsettings.
	self deny: pragma identicalTo: nil.
	self assert: pragma selector equals: #systemsettings.

	builder := SettingTreeBuilder new.
	VerificationFrameworkSettings verificationFrameworkSettingsGroups: builder.
	nodes := builder nodeList.

	verificationGroup := nodes detect: [ :each | each name = #ontoumlVerifications ].
	antipatternGroup := nodes detect: [ :each | each name = #ontoumlAntipatterns ].
	self assert: verificationGroup parentName equals: #openponk.
	self assert: verificationGroup item order equals: 240.
	self assert: antipatternGroup parentName equals: #openponk.
	self assert: antipatternGroup item order equals: 250.

	verificationNodes := nodes select: [ :each | each parentName = #ontoumlVerifications ].
	antipatternNodes := nodes select: [ :each | each parentName = #ontoumlAntipatterns ].
	self assert: verificationNodes size equals: 9.
	self assert: antipatternNodes size equals: 20.

	verificationNodes , antipatternNodes do: [ :settingNode |
			| declaration |
			declaration := settingNode settingDeclaration.
			self
				assert: declaration target isClass
				description: 'Setting target must be a class for Spec settings and export compatibility'.
			self assert: declaration getSelector equals: #isEnabled.
			self assert: declaration setSelector equals: #isEnabled:.
			self assert: declaration default description: 'Setting default value should be true'.
			self assert: declaration exportSettingAction identicalTo: nil ].

	verificationNodes do: [ :settingNode |
			self
				deny: (settingNode settingDeclaration description includesSubstring: 'For more information see documentation on:')
				description: 'Verification without documentation URL should not include empty documentation suffix' ].
	antipatternNodes do: [ :settingNode |
			self
				assert: (settingNode settingDeclaration description includesSubstring: 'https://ontouml.readthedocs.io/')
				description: 'Antipattern setting description should include documentation URL' ].

	sampleDeclaration := verificationNodes first settingDeclaration.
	sampleDeclaration realValue: false.
	startupAction := sampleDeclaration exportSettingAction.
	self assert: (startupAction isKindOf: StartupAction) description: 'Modified setting should export a StartupAction'
]
