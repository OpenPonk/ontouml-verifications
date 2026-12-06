"
Verifies that role classes participate directly or via generalization ancestors in at least one mandatory relational dependency (mediation, material, componentOf, memberOf, or subCollectionOf) whose source and target lower multiplicities are at least 1 (or '*').
"
Class {
	#name : 'OPOntoUMLRelationDependencyRule',
	#superclass : 'OPOntoUMLStereotypeValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Verification-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Verification-Rules'
}

{ #category : 'accessing' }
OPOntoUMLRelationDependencyRule class >> abbreviation [
	^ 'RoleMediationDependency'.
]

{ #category : 'accessing' }
OPOntoUMLRelationDependencyRule class >> targetClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
OPOntoUMLRelationDependencyRule class >> verifiedStereotypes [
	^ { OntoUMLRole.}.
]

{ #category : 'verification' }
OPOntoUMLRelationDependencyRule >> putRoleAndItsPredecessors: aRole intoSet: aSet [
	aSet add: aRole.
	aRole generalizations ifEmpty: [ ^ self. ].
	aRole generalizations do: [ :generalization | 
		   ({ OntoUMLRole. OntoUMLRoleMixin. } includes: (self class getStereotype: generalization general) class) ifTrue: [ 
			(aSet includes: generalization general) ifFalse: [
				(self putRoleAndItsPredecessors: generalization general intoSet: aSet) ]. ]. ].	
]

{ #category : 'validating' }
OPOntoUMLRelationDependencyRule >> validateObject: aVerifiedObject inModel: aVerifiedModel [

	| roleTree |
	roleTree := Set new.
	self putRoleAndItsPredecessors: aVerifiedObject intoSet: roleTree.
	(self isMandatoryRelationConnectedTo: roleTree withModel: aVerifiedModel) ifFalse: [
			^ { (self errorFor: aVerifiedObject text: (self class getStereotype: aVerifiedObject) class name
				   ,
				   ' has to have at least one association stereotyped as mediation, material, componentOf, memberOf or subCollectionOf, with multiplicities on both ends >= 1.') } ].
	^ {  }
]
