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
OPOntoUMLRelationDependencyRule >> fulfillsRelationalDependency: aRelation [

	| sourceLowerBound targetLowerBound |
	sourceLowerBound := (OntoUMLModelQuery getSourceEndFrom: aRelation) lower.
	targetLowerBound := (OntoUMLModelQuery getTargetEndFrom: aRelation) lower.
	^ sourceLowerBound >= 1 and: [ targetLowerBound >= 1 ]
]

{ #category : 'verification' }
OPOntoUMLRelationDependencyRule >> isMandatoryRelationConnectedTo: aObjectCollection withModel: aVerifiedModel [
	| relations |
	"Get all relations connected to one or more objects from aObjectCollection."
	relations := OntoUMLModelQuery getAssociationsFrom: aVerifiedModel
		filterBy: [ :association |
			({OntoUMLMediation. OntoUMLMaterial. OntoUMLComponentOf. OntoUMLMemberOf. OntoUMLSubCollectionOf.}
				includes: (self class getStereotype: association) class)
					and: [ association memberEnds anySatisfy: [ :end | aObjectCollection includes: end type ]. ]. ].
	"Filter out all relations that don't fulfill relation dependecy."	
	^ relations anySatisfy: [ :relation | self fulfillsRelationalDependency: relation ].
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
