helpers
urlsOpenedByClickingLabelWithText: aString in: aMicrodownString
	"Render aMicrodownString, click the center of the first word of the label whose text is aString and answer the URLs the link action received."

	| opened renderer document label |
	opened := OrderedCollection new.
	renderer := MdBlRenderer new.
	renderer linkAction: [ :url | opened add: url ].
	document := renderer renderString: aMicrodownString.
	self layOut: document.
	label := (document allChildrenBreadthFirstSelect: [ :each | each isKindOf: ToLabel ]) detect: [ :each |
		         each text asString = aString ].
	(self wordsOf: label) first eventSimulator click.
	space settle.
	^ opened asArray