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

{ #category : 'private' }
OPOntoUMLValidatorTest >> assertUnnamedWarningFor: aRuleClass target: aTarget inModel: aModelElements [

	| messages |
	messages := aRuleClass validate: aTarget inModel: aModelElements.
	self assert: messages size equals: 1.
	self
		assert: (messages anyOne messageText includesSubstring: 'unnamed')
		description: aRuleClass name , ' must format nil class name as unnamed'
]

{ #category : 'private' }
OPOntoUMLValidatorTest >> newGeneralizationFrom: aGeneral to: aSpecific [

	^ OPUMLGeneralization new
		  general: aGeneral;
		  specific: aSpecific;
		  yourself
]

{ #category : 'private' }
OPOntoUMLValidatorTest >> newUnnamedAssociationFrom: aSource to: aTarget withStereotype: aStereotypeClass [

	| association |
	association := OPUMLAssociation new.
	OPUMLProperty new
		name: '';
		lowerValue: (OPUMLLiteralInteger new value: 1);
		upperValue: (OPUMLLiteralUnlimitedNatural new value: 1);
		owningAssociation: association;
		type: aSource.
	OPUMLProperty new
		name: '';
		lowerValue: (OPUMLLiteralInteger new value: 1);
		upperValue: (OPUMLLiteralUnlimitedNatural new value: 1);
		owningAssociation: association;
		type: aTarget.
	association memberEnds addAll: association ownedEnds.
	association applyStereotype: aStereotypeClass new.
	^ association
]

{ #category : 'private' }
OPOntoUMLValidatorTest >> newUnnamedClassWithStereotype: aStereotypeClass [

	^ OPUMLClass new
		  applyStereotype: aStereotypeClass new;
		  yourself
]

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
OPOntoUMLValidatorTest >> testAllRulesHandleInvalidAssociationEndpointRelationsWithoutCrashing [

	| model kindA kindB relator plainClass material plainAssociation mediationToMaterial mediationToPlainAssoc formalToMaterial componentOfFromMaterial reversedDerivation derivationToPlainClass buildAssociation verifyResults antipatternResults |
	buildAssociation := [ :source :target :stereotype :targetLower |
		                    | association |
		                    association := OPUMLAssociation new.
		                    OPUMLProperty new
			                    name: '';
			                    lowerValue: (OPUMLLiteralInteger new value: 1);
			                    upperValue: (OPUMLLiteralUnlimitedNatural new value: 1);
			                    owningAssociation: association;
			                    type: source.
		                    OPUMLProperty new
			                    name: '';
			                    lowerValue: (OPUMLLiteralInteger new value: targetLower);
			                    upperValue: (OPUMLLiteralUnlimitedNatural new value: targetLower);
			                    owningAssociation: association;
			                    type: target.
		                    stereotype ifNotNil: [ association applyStereotype: stereotype ].
		                    association ].
	kindA := OPUMLClass new
		         name: 'KindA';
		         applyStereotype: OntoUMLKind new;
		         yourself.
	kindB := OPUMLClass new
		         name: 'KindB';
		         applyStereotype: OntoUMLKind new;
		         yourself.
	relator := OPUMLClass new
		           name: 'Relator';
		           applyStereotype: OntoUMLRelator new;
		           yourself.
	plainClass := OPUMLClass new name: 'PlainClass'.
	material := buildAssociation valueWithArguments: {
			            kindA.
			            kindB.
			            OntoUMLMaterial new.
			            1 }.
	plainAssociation := buildAssociation valueWithArguments: {
			                    kindA.
			                    kindB.
			                    nil.
			                    1 }.
	mediationToMaterial := buildAssociation valueWithArguments: {
			                       relator.
			                       material.
			                       OntoUMLMediation new.
			                       1 }.
	mediationToPlainAssoc := buildAssociation valueWithArguments: {
			                         relator.
			                         plainAssociation.
			                         OntoUMLMediation new.
			                         1 }.
	formalToMaterial := buildAssociation valueWithArguments: {
			                    kindA.
			                    material.
			                    OntoUMLDomainFormal new.
			                    1 }.
	componentOfFromMaterial := buildAssociation valueWithArguments: {
			                           material.
			                           kindA.
			                           OntoUMLComponentOf new.
			                           2 }.
	reversedDerivation := buildAssociation valueWithArguments: {
			                      material.
			                      relator.
			                      OntoUMLDerivation new.
			                      1 }.
	derivationToPlainClass := buildAssociation valueWithArguments: {
			                          relator.
			                          plainClass.
			                          OntoUMLDerivation new.
			                          1 }.
	model := OPUMLPackage new.
	model packagedElements addAll: {
			kindA.
			kindB.
			relator.
			plainClass.
			material.
			plainAssociation.
			mediationToMaterial.
			mediationToPlainAssoc.
			formalToMaterial.
			componentOfFromMaterial.
			reversedDerivation.
			derivationToPlainClass }.
	verifyResults := OPOntoUMLValidator forVerifications validate: model.
	antipatternResults := OPOntoUMLValidator forAntipatterns validate: model.
	self
		assert: (verifyResults hasErrorsFor: mediationToMaterial)
		description: 'Mediation targeting Material must produce verification error'.
	self
		assert: (verifyResults hasErrorsFor: mediationToPlainAssoc)
		description: 'Mediation targeting unstereotyped Association must produce verification error'.
	self
		assert: (verifyResults hasErrorsFor: formalToMaterial)
		description: 'DomainFormal targeting Material must produce verification error'.
	self
		assert: (verifyResults hasErrorsFor: componentOfFromMaterial)
		description: 'ComponentOf sourced from Material must produce verification error'.
	self assert: (verifyResults hasErrorsFor: reversedDerivation) description: 'Reversed Derivation must produce verification error'.
	self
		assert: (verifyResults hasErrorsFor: derivationToPlainClass)
		description: 'Derivation targeting unstereotyped Class must produce verification error'.
	self
		assert: (antipatternResults hasWarningsFor: formalToMaterial)
		description: 'DomainFormal targeting Material must report UndefFormal warning without crashing'.
	self assertEmpty: (antipatternResults messages select: [ :each |
			 each objectReference == material and: [ each rule class == OPOntoUMLHomoFuncAntipatternRule ] ])
]

{ #category : 'tests' }
OPOntoUMLValidatorTest >> testAntipatternRulesHandleUnnamedClassesWithoutCrashing [

	| kindA kindB sub phase relator mediation parentRole childRole collective mixin subA subB genSet |
	kindA := self newUnnamedClassWithStereotype: OntoUMLKind.
	kindB := self newUnnamedClassWithStereotype: OntoUMLKind.
	sub := self newUnnamedClassWithStereotype: OntoUMLRole.
	self assertUnnamedWarningFor: OPOntoUMLDecIntAntipatternRule target: sub inModel: {
			kindA.
			kindB.
			sub.
			(self newGeneralizationFrom: kindA to: sub).
			(self newGeneralizationFrom: kindB to: sub) }.

	phase := self newUnnamedClassWithStereotype: OntoUMLPhase.
	relator := self newUnnamedClassWithStereotype: OntoUMLRelator.
	mediation := self newUnnamedAssociationFrom: relator to: phase withStereotype: OntoUMLMediation.
	self assertUnnamedWarningFor: OPOntoUMLDepPhaseAntipatternRule target: mediation inModel: {
			phase.
			relator.
			mediation }.

	parentRole := self newUnnamedClassWithStereotype: OntoUMLRole.
	childRole := self newUnnamedClassWithStereotype: OntoUMLRole.
	self assertUnnamedWarningFor: OPOntoUMLFreeRoleAntipatternRule target: childRole inModel: {
			parentRole.
			childRole.
			relator.
			(self newGeneralizationFrom: parentRole to: childRole).
			(self newUnnamedAssociationFrom: relator to: parentRole withStereotype: OntoUMLMediation) }.

	collective := self newUnnamedClassWithStereotype: OntoUMLCollective.
	self assertUnnamedWarningFor: OPOntoUMLHetCollAntipatternRule target: collective inModel: {
			collective.
			kindA.
			kindB.
			(self newUnnamedAssociationFrom: collective to: kindA withStereotype: OntoUMLMemberOf).
			(self newUnnamedAssociationFrom: collective to: kindB withStereotype: OntoUMLMemberOf) }.

	mixin := self newUnnamedClassWithStereotype: OntoUMLMixin.
	subA := self newUnnamedClassWithStereotype: OntoUMLSubKind.
	subB := self newUnnamedClassWithStereotype: OntoUMLSubKind.
	self assertUnnamedWarningFor: OPOntoUMLMixIdenAntipatternRule target: mixin inModel: {
			mixin.
			kindA.
			subA.
			subB.
			(self newGeneralizationFrom: kindA to: subA).
			(self newGeneralizationFrom: kindA to: subB).
			(self newGeneralizationFrom: mixin to: subA).
			(self newGeneralizationFrom: mixin to: subB) }.

	mixin := self newUnnamedClassWithStereotype: OntoUMLMixin.
	self assertUnnamedWarningFor: OPOntoUMLMixRigAntipatternRule target: mixin inModel: {
			mixin.
			kindA.
			kindB.
			(self newGeneralizationFrom: mixin to: kindA).
			(self newGeneralizationFrom: mixin to: kindB) }.

	genSet := OPUMLGeneralizationSet new.
	sub := self newGeneralizationFrom: kindA to: phase.
	sub generalizationSets: { genSet }.
	self assertUnnamedWarningFor: OPOntoUMLUndefPhaseAntipatternRule target: genSet inModel: {
			kindA.
			phase.
			sub.
			genSet }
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
			OntoUMLDerivation.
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
OPOntoUMLValidatorTest >> testRelationAntipatternRulesHandleUnnamedClassesWithoutCrashing [

	| kind relatorA relatorB part wholeA wholeB subkind medA whole partA partB |
	kind := self newUnnamedClassWithStereotype: OntoUMLKind.
	relatorA := self newUnnamedClassWithStereotype: OntoUMLRelator.
	relatorB := self newUnnamedClassWithStereotype: OntoUMLRelator.
	self assertUnnamedWarningFor: OPOntoUMLMultDepAntipatternRule target: kind inModel: {
			kind.
			relatorA.
			relatorB.
			(self newUnnamedAssociationFrom: relatorA to: kind withStereotype: OntoUMLMediation).
			(self newUnnamedAssociationFrom: relatorB to: kind withStereotype: OntoUMLMediation) }.

	part := self newUnnamedClassWithStereotype: OntoUMLKind.
	wholeA := self newUnnamedClassWithStereotype: OntoUMLRole.
	wholeB := self newUnnamedClassWithStereotype: OntoUMLRole.
	self assertUnnamedWarningFor: OPOntoUMLPartOverAntipatternRule target: part inModel: {
			part.
			kind.
			wholeA.
			wholeB.
			(self newGeneralizationFrom: kind to: wholeA).
			(self newGeneralizationFrom: kind to: wholeB).
			(self newUnnamedAssociationFrom: wholeA to: part withStereotype: OntoUMLComponentOf).
			(self newUnnamedAssociationFrom: wholeB to: part withStereotype: OntoUMLComponentOf) }.

	subkind := self newUnnamedClassWithStereotype: OntoUMLSubKind.
	medA := self newUnnamedAssociationFrom: relatorA to: kind withStereotype: OntoUMLMediation.
	medA memberEnds second upperValue value: 2.
	self assertUnnamedWarningFor: OPOntoUMLRelOverAntipatternRule target: relatorA inModel: {
			relatorA.
			kind.
			subkind.
			(self newGeneralizationFrom: kind to: subkind).
			medA.
			(self newUnnamedAssociationFrom: relatorA to: subkind withStereotype: OntoUMLMediation) }.

	self assertUnnamedWarningFor: OPOntoUMLRelRigAntipatternRule target: relatorA inModel: {
			relatorA.
			kind.
			(self newUnnamedAssociationFrom: relatorA to: kind withStereotype: OntoUMLMediation) }.

	whole := self newUnnamedClassWithStereotype: OntoUMLKind.
	partA := self newUnnamedClassWithStereotype: OntoUMLRole.
	partB := self newUnnamedClassWithStereotype: OntoUMLRole.
	self assertUnnamedWarningFor: OPOntoUMLWholeOverAntipatternRule target: whole inModel: {
			whole.
			kind.
			partA.
			partB.
			(self newGeneralizationFrom: kind to: partA).
			(self newGeneralizationFrom: kind to: partB).
			(self newUnnamedAssociationFrom: whole to: partA withStereotype: OntoUMLComponentOf).
			(self newUnnamedAssociationFrom: whole to: partB withStereotype: OntoUMLComponentOf) }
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
OPOntoUMLValidatorTest >> testValidRelatorModelWithDerivationPassesVerificationsAndAntipatterns [

	| model generalA generalB roleA roleB relator mediationA mediationB material derivation buildAssociation verifyResults antipatternResults |
	buildAssociation := [ :source :target :stereotype |
		                    | association |
		                    association := OPUMLAssociation new.
		                    OPUMLProperty new
			                    name: '';
			                    lowerValue: (OPUMLLiteralInteger new value: 1);
			                    upperValue: (OPUMLLiteralUnlimitedNatural new value: 1);
			                    owningAssociation: association;
			                    type: source.
		                    OPUMLProperty new
			                    name: '';
			                    lowerValue: (OPUMLLiteralInteger new value: 1);
			                    upperValue: (OPUMLLiteralUnlimitedNatural new value: 1);
			                    owningAssociation: association;
			                    type: target.
		                    association applyStereotype: stereotype.
		                    association ].
	generalA := OPUMLClass new
		            name: 'GeneralA';
		            applyStereotype: OntoUMLKind new;
		            yourself.
	generalB := OPUMLClass new
		            name: 'GeneralB';
		            applyStereotype: OntoUMLKind new;
		            yourself.
	roleA := OPUMLClass new
		         name: 'RoleA';
		         applyStereotype: OntoUMLRole new;
		         yourself.
	roleB := OPUMLClass new
		         name: 'RoleB';
		         applyStereotype: OntoUMLRole new;
		         yourself.
	relator := OPUMLClass new
		           name: 'Relator';
		           applyStereotype: OntoUMLRelator new;
		           yourself.
	OPUMLGeneralization new
		general: generalA;
		specific: roleA.
	OPUMLGeneralization new
		general: generalB;
		specific: roleB.
	mediationA := buildAssociation value: relator value: roleA value: OntoUMLMediation new.
	mediationB := buildAssociation value: relator value: roleB value: OntoUMLMediation new.
	material := buildAssociation value: roleA value: roleB value: OntoUMLMaterial new.
	derivation := buildAssociation value: relator value: material value: OntoUMLDerivation new.
	model := OPUMLPackage new.
	model packagedElements addAll: {
			generalA.
			generalB.
			roleA.
			roleB.
			relator.
			mediationA.
			mediationB.
			material.
			derivation }.
	verifyResults := OPOntoUMLValidator forVerifications validate: model.
	antipatternResults := OPOntoUMLValidator forAntipatterns validate: model.
	self assertEmpty: verifyResults messages.
	self assertEmpty: antipatternResults messages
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

{ #category : 'tests' }
OPOntoUMLValidatorTest >> testValidatedObjectsInRecursivelyIncludesNestedPackagesAndSkipsCommonTypes [

	| rootPackage commonTypesPackage subPackage deepPackage kind mode deepClass association generalization generalizationSet validator validatedObjects validationResults |
	rootPackage := OPUMLPackage new name: 'Root'.
	commonTypesPackage := OPUmlCommonTypesFactory new commonTypesPackage.
	subPackage := OPUMLPackage new name: 'DomainSubPackage'.
	deepPackage := OPUMLPackage new name: 'DeepSubPackage'.

	kind := OPUMLClass new
		        name: 'Person';
		        applyStereotype: OntoUMLKind new;
		        yourself.
	mode := OPUMLClass new
		        name: 'UncharacterizedMode';
		        applyStereotype: OntoUMLMode new;
		        yourself.
	deepClass := OPUMLClass new
		             name: 'NestedSubKind';
		             applyStereotype: OntoUMLSubKind new;
		             yourself.
	generalization := OPUMLGeneralization new
		                  general: kind;
		                  specific: deepClass;
		                  yourself.
	generalizationSet := OPUMLGeneralizationSet new
		                     generalizations: { generalization };
		                     yourself.
	association := OPUMLAssociation new name: 'assoc'.

	deepPackage packagedElements add: deepClass.
	subPackage packagedElements addAll: {
			kind.
			mode.
			association.
			generalizationSet.
			deepPackage }.
	rootPackage packagedElements addAll: {
			commonTypesPackage.
			subPackage }.

	validator := OPOntoUMLValidator forVerifications.
	validatedObjects := validator validatedObjectsIn: rootPackage.
	self assertCollection: validatedObjects hasSameElements: {
			kind.
			mode.
			deepClass.
			association.
			generalization.
			generalizationSet }.

	validationResults := validator validate: rootPackage.
	self
		assert: (validationResults messages anySatisfy: [ :each |
				 each objectReference == mode and: [ each rule class == OPOntoUMLCharacterizedRule ] ])
		description: 'Validator must report verification errors on classes inside nested packages'
]
