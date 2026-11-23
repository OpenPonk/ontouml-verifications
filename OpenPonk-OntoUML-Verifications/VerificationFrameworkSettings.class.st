"
Manages the configuration and toggle settings for various OntoUML model verifications and anti-pattern detections within the framework.
"
Class {
	#name : 'VerificationFrameworkSettings',
	#superclass : 'Object',
	#instVars : [
		'settings'
	],
	#classInstVars : [
		'settingsInstance'
	],
	#category : 'OpenPonk-OntoUML-Verifications-Settings',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Settings'
}

{ #category : 'settings' }
VerificationFrameworkSettings class >> addSettingsFor: aVerificationClasses to: aBuilder inGroup: aGroupSymbol classType: aClassType [

	((aVerificationClasses reject: #isAbstract) sorted: [ :first :second | first name <= second name ]) do: [ :verificationClass |
			| settingName |
			settingName := (String streamContents: [ :stream |
					                stream << 'access'.
					                stream << verificationClass name ]) asSymbol.
			(aBuilder setting: settingName)
				parent: aGroupSymbol;
				target: verificationClass;
				getSelector: #isEnabled;
				setSelector: #isEnabled:;
				default: true;
				label: verificationClass name;
				description: (self descriptionFor: verificationClass classType: aClassType) ]
]

{ #category : 'settings' }
VerificationFrameworkSettings class >> descriptionFor: aVerificationClass classType: aClassType [

	| referenceUrl |
	referenceUrl := OntoUMLDotOrgReferences getDefinitionReferenceForClass: aVerificationClass.
	^ String streamContents: [ :stream |
			  stream << 'Allow or deny detection of this '.
			  stream << aClassType.
			  stream << '.'.
			  referenceUrl isNotEmpty ifTrue: [
					  stream << ' For more information see documentation on: '.
					  stream << referenceUrl ] ]
]

{ #category : 'access' }
VerificationFrameworkSettings class >> getInstance [
	settingsInstance ifNil: [ settingsInstance := self new. ].
	^ settingsInstance.
]

{ #category : 'access' }
VerificationFrameworkSettings class >> resetVerificationSettings [
	 settingsInstance := nil.
]

{ #category : 'settings' }
VerificationFrameworkSettings class >> verificationFrameworkSettingsGroups: aBuilder [

	<systemsettings>
	| controller |
	(aBuilder group: #ontoumlAntipatterns)
		label: 'OntoUML Anti-patterns';
		parent: #openponk;
		order: 250.
	(aBuilder group: #ontoumlVerifications)
		label: 'OntoUML Verifications';
		parent: #openponk;
		order: 240.
	controller := VerificationController new.
	self
		addSettingsFor: controller getVerifications
		to: aBuilder
		inGroup: #ontoumlVerifications
		classType: 'verification'.
	self
		addSettingsFor: controller getAntiPatternVerifications
		to: aBuilder
		inGroup: #ontoumlAntipatterns
		classType: 'anti-pattern'
]

{ #category : 'access' }
VerificationFrameworkSettings >> getSettingFor: aVerificationClass [

	^ settings at: aVerificationClass ifAbsentPut: [ true ]
]

{ #category : 'initialization' }
VerificationFrameworkSettings >> initialize [

	| controller |
	super initialize.
	controller := VerificationController new.
	settings := Dictionary new.
	controller getVerifications reject: #isAbstract thenDo: [ :verificationClass | settings at: verificationClass put: true ].
	controller getAntiPatternVerifications
		reject: #isAbstract
		thenDo: [ :antipatternClass | settings at: antipatternClass put: true ]
]

{ #category : 'access' }
VerificationFrameworkSettings >> setSettingFor: aVerificationClass withValue: aValue [
	settings at: aVerificationClass put: aValue.
]
