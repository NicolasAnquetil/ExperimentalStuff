helpers
urlsOpenedByClickingCharacter: anIndex of: aLabelText in: aMicrodownString
	"Render aMicrodownString, click the label whose text is aLabelText on its character number anIndex and answer the URLs the link action received."

	| opened renderer document label word start position |
	opened := OrderedCollection new.
	renderer := MdBlRenderer new.
	renderer linkAction: [ :url | opened add: url ].
	document := renderer renderString: aMicrodownString.
	self layOut: document.
	label := (document allChildrenBreadthFirstSelect: [ :each | each isKindOf: ToLabel ]) detect: [ :each |
		         each text asString = aLabelText ].
	start := 0.
	word := (self wordsOf: label) detect: [ :each |
			        start := start + each text size.
			        start >= anIndex ].
	position := word localPointToGlobal: (word screenPositionAt: anIndex - (start - word text size)) + (2 @ 0).
	label eventSimulator
		mouseDownAt: position;
		mouseUpAt: position.
	space settle.
	^ opened asArray