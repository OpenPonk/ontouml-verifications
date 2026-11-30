"
Verifies documentation hyperlinks and external reference integrity pointing to the OntoUML specification portal.
"
Class {
	#name : 'OPOntoUMLDotOrgReferencesTest',
	#superclass : 'TestCase',
	#category : 'OpenPonk-OntoUML-Verifications-Tests-DocumentationReferences',
	#package : 'OpenPonk-OntoUML-Verifications-Tests',
	#tag : 'DocumentationReferences'
}

{ #category : 'tests' }
OPOntoUMLDotOrgReferencesTest >> testGetDefinitionReferenceFor [

	| kind class domainFormal |
	kind := OPUMLClass new.
	kind applyStereotype: OntoUMLKind new.
	class := OPUMLClass new.
	domainFormal := OPUMLAssociation new.
	domainFormal applyStereotype: OntoUMLDomainFormal new.
	self
		assert: (OPOntoUMLDotOrgReferences getDefinitionReferenceFor: kind)
		equals: 'https://ontouml.readthedocs.io/en/latest/classes/sortals/kind/index.html'.
	self assert: (OPOntoUMLDotOrgReferences getDefinitionReferenceFor: class) equals: ''.
	self
		assert: (OPOntoUMLDotOrgReferences getDefinitionReferenceFor: domainFormal)
		equals: 'https://ontouml.readthedocs.io/en/latest/relationships/formal/index.html'
]

{ #category : 'tests' }
OPOntoUMLDotOrgReferencesTest >> testGetDefinitionReferenceForClass [

	self assert: (OPOntoUMLDotOrgReferences getDefinitionReferenceForClass: OPOntoUMLValidationRule) equals: ''.
	self assert: (OPOntoUMLDotOrgReferences getDefinitionReferenceForClass: OPOntoUMLAllowedSubtypesRule) equals: ''.
	self
		assert: (OPOntoUMLDotOrgReferences getDefinitionReferenceForClass: OPOntoUMLFreeRoleAntipatternRule)
		equals: 'https://ontouml.readthedocs.io/en/latest/anti-patterns/FreeRole/index.html'
]

{ #category : 'tests' }
OPOntoUMLDotOrgReferencesTest >> testGetDefinitionReferenceForStereotype [

	| methodList |
	methodList := (OPOntoUMLDotOrgReferences class localMethods collect: [ :method | method selector ]) select: [ :methodName |
		              methodName matchesRegex: 'getDefinitionReferenceFor.+' ].
	methodList := methodList reject: [ :methodName | methodName matchesRegex: 'getDefinitionReferenceFor.*\:' ].
	self denyEmpty: methodList.
	methodList do: [ :methodName |
			| url |
			url := (Message selector: methodName) sendTo: OPOntoUMLDotOrgReferences.
			self
				assert: (url isEmpty or: [
						 url matchesRegex: 'https?\:\/\/(www\.)?[-a-zA-Z0-9@%._:+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@%_:+.~#?&//=]*)' ])
				description: (String streamContents: [ :stream |
							 stream << 'Method '.
							 stream << methodName asString.
							 stream << ' did not return an url, but returned this instead: '.
							 stream << url asString ]) ]
]
