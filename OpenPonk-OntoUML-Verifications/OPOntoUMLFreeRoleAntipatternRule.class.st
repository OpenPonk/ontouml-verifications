"
I am verification for FreeRole anti-pattern. 

Overriden methods: verifiedClass, verifiedSterotypes, verifyObject:withModel:

Documentation for FreeRole anti-pattern can be found on ontouml.org. Direct link is located in OntoUMLDotOrgReferences getDefinitionReferenceForFreeRole.
"
Class {
	#name : 'OPOntoUMLFreeRoleAntipatternRule',
	#superclass : 'OPOntoUMLStereotypeAntipatternRule',
	#category : 'OpenPonk-OntoUML-Verifications-Antipattern-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Antipattern-Rules'
}

{ #category : 'accessing' }
OPOntoUMLFreeRoleAntipatternRule class >> abbreviation [
	^ 'FreeRole'.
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
OPOntoUMLFreeRoleAntipatternRule >> isFreeRoleOccuringFor: aVerifiedObject withModel: aVerifiedModel [
	| roleAncestors |
	 "Get all ancestors stereotyped as Rolen."
	roleAncestors := (OntoUMLModelQuery getAncestorsFor: aVerifiedObject) select: [ :ancestor |
		 (OntoUMLModelQuery isStereotypeOf: ancestor oclKindOf: 'Role'). ].
	"Check if there is at least one mandatory relation connected to object in the roleAncestors collection."
	^ self isMandatoryRelationConnectedTo: roleAncestors withModel: aVerifiedModel.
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
						    stream << 'Role '.
						    stream << (self displayNameFor: aVerifiedObject).
						    stream << ' should be directly connected with at least one relation.' ])) } ].
	"Role with unfullfiled relation dependency is covered by verifications."
	^ {  }
]
