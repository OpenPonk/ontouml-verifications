"
Abstract base class for OntoUML model validation and anti-pattern detection commands activated when the OntoUML profile is applied.
"
Class {
	#name : 'OPOntoUMLValidateModelCommand',
	#superclass : 'OPValidateModelCommand',
	#category : 'OpenPonk-OntoUML-Verifications-Commands',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Commands'
}

{ #category : 'testing' }
OPOntoUMLValidateModelCommand class >> canBeExecutedInEditor: anEditor [

	^ self isAbstract not and: [ OntoUMLProfileFactory isAppliedTo: anEditor ]
]

{ #category : 'testing' }
OPOntoUMLValidateModelCommand class >> isAbstract [

	^ self == OPOntoUMLValidateModelCommand
]

{ #category : 'accessing' }
OPOntoUMLValidateModelCommand >> defaultMenuIcon [

	^ OntoUMLIcons ontoumlIcon
]
