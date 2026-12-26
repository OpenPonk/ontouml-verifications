"
Validates OntoUML models by extracting packaged classes, associations, generalizations, and generalization sets and evaluating enabled verification or anti-pattern rules.
"
Class {
	#name : 'OPOntoUMLValidator',
	#superclass : 'OPModelValidator',
	#category : 'OpenPonk-OntoUML-Verifications-Validators',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Validators'
}

{ #category : 'instance creation' }
OPOntoUMLValidator class >> forAntipatterns [

	^ self forCategory: #antipattern
]

{ #category : 'instance creation' }
OPOntoUMLValidator class >> forVerifications [

	^ self forCategory: #verification
]

{ #category : 'settings' }
OPOntoUMLValidator class >> settingsOn: aBuilder [

	<systemsettings>
	(aBuilder group: #ontoumlVerifications)
		label: 'OntoUML Verifications';
		parent: #openponk;
		order: 240.
	(aBuilder group: #ontoumlAntipatterns)
		label: 'OntoUML Anti-patterns';
		parent: #openponk;
		order: 250.
	OPValidationSettings addSettingsFor: self forVerifications allRules to: aBuilder inGroup: #ontoumlVerifications.
	OPValidationSettings addSettingsFor: self forAntipatterns allRules to: aBuilder inGroup: #ontoumlAntipatterns
]

{ #category : 'private' }
OPOntoUMLValidator >> collectPackagedElementsFrom: aPackage into: aCollection [

	aPackage packagedElements do: [ :eachElement |
			(eachElement isKindOf: OPUMLPackage)
				ifTrue: [
						eachElement name = OPUmlCommonTypesFactory commonTypesPackageName ifFalse: [
							self collectPackagedElementsFrom: eachElement into: aCollection ] ]
				ifFalse: [ aCollection add: eachElement ] ]
]

{ #category : 'accessing' }
OPOntoUMLValidator >> modelContextFor: aModel [

	^ self validatedObjectsIn: aModel
]

{ #category : 'accessing' }
OPOntoUMLValidator >> ruleBaseClass [

	^ OPOntoUMLValidationRule
]

{ #category : 'accessing' }
OPOntoUMLValidator >> title [

	^ ruleCategory == #antipattern
		  ifTrue: [ 'OntoUML Anti-patterns' ]
		  ifFalse: [ 'OntoUML Verifications' ]
]

{ #category : 'accessing' }
OPOntoUMLValidator >> validatedObjectsIn: aModel [

	| elements verifiedObjects generalizations |
	elements := OrderedCollection new.
	self collectPackagedElementsFrom: aModel into: elements.
	verifiedObjects := OrderedCollection new.
	elements
		select: [ :eachElement | (eachElement isKindOf: OPUMLClass) or: [ eachElement isKindOf: OPUMLAssociation ] ]
		thenDo: [ :eachElement | verifiedObjects add: eachElement ].
	generalizations := (verifiedObjects flatCollect: [ :eachObject | eachObject generalizations ]) asSet.
	verifiedObjects addAll: generalizations.
	verifiedObjects addAll: (OntoUMLModelQuery getGeneralizationSetsFrom: elements) asSet.
	^ verifiedObjects
]

{ #category : 'accessing' }
OPOntoUMLValidator >> validatesModelRoot [

	^ false
]
