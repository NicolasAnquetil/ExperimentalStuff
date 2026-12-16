helpers
urlsOpenedByClickingCenterOfLabelWithText: aString in: aMicrodownString
	"Like #urlsOpenedByClickingLabelWithText:in:, but click the center of the label itself, which may be right of its text."

	| opened renderer document label |
	opened := OrderedCollection new.
	renderer := MdBlRenderer new.
	renderer linkAction: [ :url | opened add: url ].
	document := renderer renderString: aMicrodownString.
	self layOut: document.
	label := (document allChildrenBreadthFirstSelect: [ :each | each isKindOf: ToLabel ]) detect: [ :each |
		         each text asString = aString ].
	label eventSimulator click.
	space settle.
	^ opened asArray