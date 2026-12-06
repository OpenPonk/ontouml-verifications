"
I represent tests for Verification.
"
Class {
	#name : 'OPOntoUMLValidationRuleTest',
	#superclass : 'TestCase',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-Rules',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'Rules'
}

{ #category : 'constants' }
OPOntoUMLValidationRuleTest >> getTestedClass [
	^ OPOntoUMLValidationRule.
]

{ #category : 'constants' }
OPOntoUMLValidationRuleTest >> getVerifiedClass [
	^ nil.
]

{ #category : 'constants' }
OPOntoUMLValidationRuleTest >> getVerifiedClassInstance [
	^ nil.
]

{ #category : 'tests' }
OPOntoUMLValidationRuleTest >> testAbbreviations [

	self assert: OPOntoUMLValidationRule abbreviation equals: 'OPOntoUMLValidationRule'.
	self assert: OPOntoUMLStereotypeValidationRule abbreviation equals: 'OPOntoUMLStereotypeValidationRule'.
	self assert: OPOntoUMLRelationEndValidationRule abbreviation equals: 'OPOntoUMLRelationEndValidationRule'.
	self assert: OPOntoUMLAllowedSubtypesRule abbreviation equals: 'AllowedSubtypes'.
	self assert: OPOntoUMLAllowedSupertypesRule abbreviation equals: 'AllowedSupertypes'.
	self assert: OPOntoUMLCharacterizedRule abbreviation equals: 'Characterized'.
	self assert: OPOntoUMLIdentityRequiredRule abbreviation equals: 'IdentityRequired'.
	self assert: OPOntoUMLPartOfGeneralizationSetRule abbreviation equals: 'PartOfGenSet'.
	self assert: OPOntoUMLRelationDependencyRule abbreviation equals: 'RoleMediationDependency'.
	self assert: OPOntoUMLRelationSourceRule abbreviation equals: 'RelationSource'.
	self assert: OPOntoUMLRelationTargetRule abbreviation equals: 'RelationTarget'.
	self assert: OPOntoUMLRelatorMediationDependencyRule abbreviation equals: 'RelatorMediationDependency'.
	self assert: OPOntoUMLAllowedSubtypesRule ruleName equals: 'AllowedSubtypes'.
	self assert: OPOntoUMLBinOverAntipatternRule ruleName equals: 'BinOver'
]

{ #category : 'tests' }
OPOntoUMLValidationRuleTest >> testAntipatternAbbreviations [

	| expected |
	expected := {
		            (OPOntoUMLBinOverAntipatternRule -> 'BinOver').
		            (OPOntoUMLDecIntAntipatternRule -> 'DecInt').
		            (OPOntoUMLDepPhaseAntipatternRule -> 'DepPhase').
		            (OPOntoUMLFreeRoleAntipatternRule -> 'FreeRole').
		            (OPOntoUMLGSRigAntipatternRule -> 'GSRig').
		            (OPOntoUMLHetCollAntipatternRule -> 'HetColl').
		            (OPOntoUMLHomoFuncAntipatternRule -> 'HomoFunc').
		            (OPOntoUMLImpAbsAntipatternRule -> 'ImpAbs').
		            (OPOntoUMLMixIdenAntipatternRule -> 'MixIden').
		            (OPOntoUMLMixRigAntipatternRule -> 'MixRig').
		            (OPOntoUMLMultDepAntipatternRule -> 'MultDep').
		            (OPOntoUMLPartOverAntipatternRule -> 'PartOver').
		            (OPOntoUMLRelCompAntipatternRule -> 'RelComp').
		            (OPOntoUMLRelOverAntipatternRule -> 'RelOver').
		            (OPOntoUMLRelRigAntipatternRule -> 'RelRig').
		            (OPOntoUMLRelSpecAntipatternRule -> 'RelSpec').
		            (OPOntoUMLRepRelAntipatternRule -> 'RepRel').
		            (OPOntoUMLUndefFormalAntipatternRule -> 'UndefFormal').
		            (OPOntoUMLUndefPhaseAntipatternRule -> 'UndefPhase').
		            (OPOntoUMLWholeOverAntipatternRule -> 'WholeOver') }.
	expected do: [ :association |
			| verificationClass expectedAbbreviation reference |
			verificationClass := association key.
			expectedAbbreviation := association value.
			self assert: verificationClass abbreviation equals: expectedAbbreviation.
			reference := OPOntoUMLDotOrgReferences getDefinitionReferenceForClass: verificationClass.
			self assert: reference isString description: 'Documentation reference must be a string'.
			self
				assert: (reference includesSubstring: expectedAbbreviation)
				description: 'Documentation reference must contain antipattern abbreviation' ]
]

{ #category : 'tests' }
OPOntoUMLValidationRuleTest >> testAntipatternBaseRuleDefaults [

	self assert: OPOntoUMLAntipatternRule ruleCategory equals: #antipattern.
	self assert: OPOntoUMLStereotypeAntipatternRule ruleCategory equals: #antipattern.
	self assert: OPOntoUMLAntipatternRule abbreviation equals: 'OPOntoUMLAntipatternRule'.
	self assert: OPOntoUMLStereotypeAntipatternRule abbreviation equals: 'OPOntoUMLStereotypeAntipatternRule'.
	self assert: OPOntoUMLAntipatternRule documentationUrl equals: ''.
	self assert: OPOntoUMLStereotypeAntipatternRule documentationUrl equals: ''
]

{ #category : 'tests' }
OPOntoUMLValidationRuleTest >> testCanVerify [

	self
		deny: (OPOntoUMLValidationRule canValidate: Object new)
		description: 'Abstract OPOntoUMLValidationRule must not validate arbitrary objects'
]

{ #category : 'tests' }
OPOntoUMLValidationRuleTest >> testDocumentationUrlAndDefaultDocumentationReference [

	| kind |
	kind := OPUMLClass new applyStereotype: OntoUMLKind new.
	self assert: OPOntoUMLValidationRule documentationUrl equals: ''.
	self assert: OPOntoUMLAllowedSubtypesRule documentationUrl equals: ''.
	self
		assert: OPOntoUMLBinOverAntipatternRule documentationUrl
		equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/BinOver/index.html'.
	self
		assert: (OPOntoUMLBinOverAntipatternRule new defaultDocumentationReferenceFor: kind)
		equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/BinOver/index.html'.
	self
		assert: (OPOntoUMLIdentityRequiredRule new defaultDocumentationReferenceFor: kind)
		equals: 'https://ontouml.readthedocs.io/en/latest/classes/sortals/kind/index.html'
]

{ #category : 'tests' }
OPOntoUMLValidationRuleTest >> testIsAbstract [

	self assert: OPOntoUMLValidationRule isAbstract description: 'Verification base class must be abstract'.
	self assert: OPOntoUMLStereotypeValidationRule isAbstract description: 'StereotypeVerification base class must be abstract'.
	self assert: OPOntoUMLAntipatternRule isAbstract description: 'Antipattern base class must be abstract'.
	self assert: OPOntoUMLStereotypeAntipatternRule isAbstract description: 'StereotypeAntipattern base class must be abstract'.
	self assert: OPOntoUMLRelationEndValidationRule isAbstract description: 'RelationEndVerification base class must be abstract'.
	self deny: OPOntoUMLAllowedSubtypesRule isAbstract description: 'AllowedSubtypesVerification must be concrete'.
	self deny: OPOntoUMLIdentityRequiredRule isAbstract description: 'IdentityRequiredVerification must be concrete'.
	self deny: OPOntoUMLRelationSourceRule isAbstract description: 'RelationSourceVerification must be concrete'.
	self deny: OPOntoUMLBinOverAntipatternRule isAbstract description: 'BinOver antipattern rule must be concrete'.
	self deny: OPOntoUMLFreeRoleAntipatternRule isAbstract description: 'FreeRole antipattern rule must be concrete'
]

{ #category : 'tests' }
OPOntoUMLValidationRuleTest >> testSharedHierarchyAndMultiplicityHelpers [

	| rule kind subkind otherKind mixinA mixinB model finiteEnd unlimitedEnd invalidEnd |
	rule := OPOntoUMLValidationRule new.
	kind := OPUMLClass new
		        name: 'Kind';
		        applyStereotype: OntoUMLKind new;
		        yourself.
	subkind := OPUMLClass new
		           name: 'SubKind';
		           applyStereotype: OntoUMLSubKind new;
		           yourself.
	otherKind := OPUMLClass new
		             name: 'OtherKind';
		             applyStereotype: OntoUMLKind new;
		             yourself.
	mixinA := OPUMLClass new
		          name: 'MixinA';
		          applyStereotype: OntoUMLMixin new;
		          yourself.
	mixinB := OPUMLClass new
		          name: 'MixinB';
		          applyStereotype: OntoUMLMixin new;
		          yourself.
	model := {
		         kind.
		         subkind.
		         otherKind.
		         mixinA.
		         mixinB.
		         (OPUMLGeneralization new
			          general: kind;
			          specific: subkind;
			          yourself).
		         (OPUMLGeneralization new
			          general: mixinA;
			          specific: kind;
			          yourself).
		         (OPUMLGeneralization new
			          general: mixinB;
			          specific: subkind;
			          yourself) }.

	self assertCollection: (rule ancestorsAndSelfOf: subkind) hasSameElements: {
			subkind.
			kind.
			mixinA.
			mixinB }.
	self assertCollection: (rule directSuperclassesOf: subkind inModel: model) hasSameElements: {
			kind.
			mixinB }.
	self assertCollection: (rule sortalDescendantsOf: mixinA in: model) hasSameElements: {
			kind.
			subkind }.
	self
		assert: (rule hasAncestorOverlapIn: {
					 subkind.
					 kind })
		description: 'Subtype and supertype must report ancestor overlap'.
	self
		deny: (rule hasAncestorOverlapIn: {
					 kind.
					 otherKind })
		description: 'Disjoint kinds must not report ancestor overlap'.
	self
		assert: (rule
				 checkOverlapForMixins: {
						 mixinA.
						 mixinB }
				 from: model)
		description: 'Mixins sharing sortal descendant must report overlap'.
	self deny: (rule checkOverlapForMixins: { mixinA } from: model) description: 'Single mixin must not report overlap with itself'.

	finiteEnd := OPUMLProperty new
		             upperValue: (OPUMLLiteralUnlimitedNatural new value: 2);
		             yourself.
	unlimitedEnd := OPUMLProperty new
		                upperValue: (OPUMLLiteralUnlimitedNatural new value: '*');
		                yourself.
	invalidEnd := OPUMLProperty new
		              upperValue: (OPUMLLiteralUnlimitedNatural new value: 'invalid');
		              yourself.
	self assert: (rule numericUpperBoundOf: finiteEnd) equals: 2.
	self assert: (rule numericUpperBoundOf: unlimitedEnd) equals: Float infinity.
	self assert: (rule numericUpperBoundOf: invalidEnd) equals: 0.
	self
		assert: (rule totalUpperMultiplicityOf: {
					 finiteEnd.
					 finiteEnd })
		equals: 4.
	self
		assert: (rule totalUpperMultiplicityOf: {
					 finiteEnd.
					 unlimitedEnd })
		equals: Float infinity
]

{ #category : 'tests' }
OPOntoUMLValidationRuleTest >> testSharedStereotypeConstants [

	self assertCollection: OPOntoUMLValidationRule identityProviders hasSameElements: {
			OntoUMLKind.
			OntoUMLCollective.
			OntoUMLQuantity.
			OntoUMLRelator.
			OntoUMLMode.
			OntoUMLQuality }.
	self assertCollection: OPOntoUMLValidationRule rigidTypes hasSameElements: {
			OntoUMLKind.
			OntoUMLSubKind.
			OntoUMLCollective.
			OntoUMLQuantity.
			OntoUMLRelator.
			OntoUMLMode.
			OntoUMLQuality.
			OntoUMLCategory }.
	self assertCollection: OPOntoUMLValidationRule antiRigidTypes hasSameElements: {
			OntoUMLRole.
			OntoUMLRoleMixin.
			OntoUMLPhase.
			OntoUMLPhaseMixin }.
	self assertCollection: OPOntoUMLValidationRule partWholeAssociations hasSameElements: {
			OntoUMLSubCollectionOf.
			OntoUMLSubQuantityOf.
			OntoUMLMemberOf.
			OntoUMLComponentOf }
]

{ #category : 'tests' }
OPOntoUMLValidationRuleTest >> testStereotypeVerificationDefaults [

	self assertEmpty: OPOntoUMLStereotypeValidationRule verifiedStereotypes.
	self
		deny: (OPOntoUMLStereotypeValidationRule canValidateStereotype: OPUMLClass new)
		description: 'StereotypeVerification without concrete stereotypes must reject unstereotyped class'.
	self
		deny: (OPOntoUMLStereotypeValidationRule canValidate: OPUMLClass new)
		description: 'Abstract StereotypeVerification must not verify unstereotyped class'
]

{ #category : 'tests' }
OPOntoUMLValidationRuleTest >> testVerifiedClass [

	self assert: self getTestedClass targetClass identicalTo: self getVerifiedClass
]

{ #category : 'tests' }
OPOntoUMLValidationRuleTest >> testVerifyObjectWithModel [

	self assertEmpty: (OPOntoUMLValidationRule validate: nil inModel: 'dummyModel').
	self should: [ OPOntoUMLValidationRule new validateObject: nil inModel: #(  ) ] raise: SubclassResponsibility
]
