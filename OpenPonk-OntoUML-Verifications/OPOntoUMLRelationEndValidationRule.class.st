"
Abstract base class for OntoUML validation rules verifying that association source or target endpoints match allowed stereotype constraints.
"
Class {
	#name : 'OPOntoUMLRelationEndValidationRule',
	#superclass : 'OPOntoUMLValidationRule',
	#category : 'OpenPonk-OntoUML-Verifications-Rules',
	#package : 'OpenPonk-OntoUML-Verifications',
	#tag : 'Rules'
}

{ #category : 'testing' }
OPOntoUMLRelationEndValidationRule class >> isAbstract [

	^ self == OPOntoUMLRelationEndValidationRule
]

{ #category : 'verification' }
OPOntoUMLRelationEndValidationRule >> getDirectParentsOf: aChild fromModel: aModel [

	^ (aModel select: [ :element | element class = OPUMLGeneralization ])
		  select: [ :generalizaion | generalizaion specific = aChild ]
		  thenCollect: [ :generalization | generalization general ]
]

{ #category : 'verification' }
OPOntoUMLRelationEndValidationRule >> getErrorMessageFor: aEnd withAssociation: aAssociation [
	^ self subclassResponsibility.
]

{ #category : 'verification' }
OPOntoUMLRelationEndValidationRule >> getParentsOf: aChild fromModel: aModel [
	| parentAccumulator |
	parentAccumulator := Set new.
	self getParentsOf: aChild fromModel: aModel withAccumulator: parentAccumulator.
	^ parentAccumulator.
]

{ #category : 'verification' }
OPOntoUMLRelationEndValidationRule >> getParentsOf: aChild fromModel: aModel withAccumulator: aParentAccumulator [ 
	| directParents |
	directParents := (self getDirectParentsOf: aChild fromModel: aModel)
		reject: [ :parent | aParentAccumulator includes: parent. ].
	aParentAccumulator addAll: directParents.
	directParents do: [ :parent | 
		self getParentsOf: parent fromModel: aModel withAccumulator: aParentAccumulator ].
	
]

{ #category : 'verification' }
OPOntoUMLRelationEndValidationRule >> getVerifiedEnd: aVerifiedAssociation [
	^ self subclassResponsibility.
]

{ #category : 'verification' }
OPOntoUMLRelationEndValidationRule >> isEndValid: anEnd withModel: aModel withAssociationStereotype: anAssociationStereotype [

	| endStereotype |
	endStereotype := self class getStereotype: anEnd.
	endStereotype ifNil: [ ^ true ].
	((self validStereotypesForEnd at: anAssociationStereotype class) anySatisfy: [ :validStereotype |
		 endStereotype class = validStereotype ]) ifTrue: [ ^ true ].
	^ endStereotype class = OntoUMLSubKind and: [
		  self isParentOfEndValid: anEnd withModel: aModel withAssociationStereotype: anAssociationStereotype ]
]

{ #category : 'verification' }
OPOntoUMLRelationEndValidationRule >> isParentOfEndValid: aEnd withModel: aModel withAssociationStereotype: aAssociationStereotype [
	| endParents endParentStereotypes |
	endParents := self getParentsOf: aEnd fromModel: aModel.
	endParents ifEmpty: [ ^ false. ].
	endParentStereotypes := endParents collect: [ :endParent | self class getStereotypeClass: endParent].
	^ (self validStereotypesForEnd at: aAssociationStereotype class)
			anySatisfy: [ :validsource | endParentStereotypes includes: validsource.].
]

{ #category : 'verification' }
OPOntoUMLRelationEndValidationRule >> validStereotypesForEnd [
	^ self subclassResponsibility.
]

{ #category : 'validating' }
OPOntoUMLRelationEndValidationRule >> validateObject: aVerifiedAssociation inModel: aVerifiedModel [
	| end associationStereotype |
	associationStereotype := self class getStereotype: aVerifiedAssociation.
	associationStereotype ifNil: [ ^ {} ]. 
	end := self getVerifiedEnd: aVerifiedAssociation .
	(self isEndValid: end withModel: aVerifiedModel withAssociationStereotype: associationStereotype)
		ifFalse: [ ^ {self getErrorMessageFor: end withAssociation: aVerifiedAssociation.}. ].
	^ {}.
]
