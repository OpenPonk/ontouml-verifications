"
A model command that runs formal verification and constraint checks on the active OntoUML model.
"
Class {
	#name : 'OPOntoUMLVerifyModelCommand',
	#superclass : 'OPOntoUMLValidateModelCommand',
	#category : 'OpenPonk-OntoUML-Verifications-Commands',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Commands'
}

{ #category : 'activation' }
OPOntoUMLVerifyModelCommand class >> modelMenuActivation [
	<classAnnotation>
	^ OPModelMenuActivation
		byItemOf: OPOntoUMLVerificationMenuGroup
		order: 10
		for: OPEditor
]

{ #category : 'accessing' }
OPOntoUMLVerifyModelCommand >> defaultMenuItemName [
	"Answers the display name of the verify model command."
	^ 'Verify model'
]

{ #category : 'accessing' }
OPOntoUMLVerifyModelCommand >> validator [

	^ OPOntoUMLValidator forVerifications
]
