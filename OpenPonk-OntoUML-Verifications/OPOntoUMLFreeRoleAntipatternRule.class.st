"
I am verification for FreeRole anti-pattern. 

Overriden methods: verifiedClass, verifiedSterotypes, verifyObject:withModel:

Documentation for FreeRole anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForFreeRole.
"
Class {
	#name : 'OPOntoUMLFreeRoleAntipatternRule',
	#superclass : 'OPOntoUMLStereotypeValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLFreeRoleAntipatternRule class >> abbreviation [
	^ 'FreeRole'.
]

{ #category : 'accessing' }
OPOntoUMLFreeRoleAntipatternRule class >> ruleCategory [

	^ #antipattern
]

{ #category : 'accessing' }
OPOntoUMLFreeRoleAntipatternRule class >> targetClass [
	^ OPUMLClass.
]

{ #category : 'constants' }
OPOntoUMLFreeRoleAntipatternRule class >> verifiedStereotypes [
	^ { OntoUMLRole. }.
]

{ #category : 'verification' }
OPOntoUMLFreeRoleAntipatternRule >> fulfillsRelationalDependency: aRelation [

	| sourceLowerBound targetLowerBound |
	sourceLowerBound := (OntoUMLModelQuery getSourceEndFrom: aRelation) lower.
	targetLowerBound := (OntoUMLModelQuery getTargetEndFrom: aRelation) lower.
	^ sourceLowerBound >= 1 and: [ targetLowerBound >= 1 ]
]

{ #category : 'verification' }
OPOntoUMLFreeRoleAntipatternRule >> isFreeRoleOccuringFor: aVerifiedObject withModel: aVerifiedModel [
	| roleAncestors |
	 "Get all ancestors stereotyped as Rolen."
	roleAncestors := (OntoUMLModelQuery getAncestorsFor: aVerifiedObject) select: [ :ancestor |
		 (OntoUMLModelQuery isStereotypeOf: ancestor oclKindOf: 'Role'). ].
	"Check if there is at least one mandatory relation connected to object in the roleAncestors collection."
	^ self isMandatoryRelationConnectedTo: roleAncestors withModel: aVerifiedModel.
]

{ #category : 'verification' }
OPOntoUMLFreeRoleAntipatternRule >> isMandatoryRelationConnectedTo: aObjectCollection withModel: aVerifiedModel [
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
OPOntoUMLFreeRoleAntipatternRule >> isRelationDependencyFulfilledFor: aVerifiedObject withModel: aVerifiedModel [
	| ancestorsAndSelf |
	"Get all ancestors stereotyped as RoleMixin."
	ancestorsAndSelf := (OntoUMLModelQuery getAncestorsFor: aVerifiedObject) select: [ :ancestor |
		 (OntoUMLModelQuery isStereotypeOf: ancestor oclKindOf: 'RoleMixin') ].
	"Add verified object to the collection."
	ancestorsAndSelf add: aVerifiedObject.
	"Check if there is at least one mandatory relation connected to object in the ancestorsAndSelf collection."
	^ self isMandatoryRelationConnectedTo: ancestorsAndSelf withModel: aVerifiedModel.
]

{ #category : 'validating' }
OPOntoUMLFreeRoleAntipatternRule >> validateObject: aVerifiedObject inModel: aVerifiedModel [
	"If relational dependecy is fulfilled directly or through relator, free role doesn't occur."

	(self isRelationDependencyFulfilledFor: aVerifiedObject withModel: aVerifiedModel) ifTrue: [ ^ {  } ].
	"Check for FreeRole occurence."
	(self isFreeRoleOccuringFor: aVerifiedObject withModel: aVerifiedModel) ifTrue: [
			^ { (self warningFor: aVerifiedObject text: (String streamContents: [ :stream |
					    stream << 'Role ' << aVerifiedObject name << ' should be directly connected with at least one relation.' ])) } ].
	"Role with unfullfiled relation dependency is covered by verifications."
	^ {  }
]
