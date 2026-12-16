helpers
urlsOpenedByClickingCharacter: anIndex of: aLabelText in: aMicrodownString
	"Render aMicrodownString, click the middle of the character number anIndex of the label whose text is aLabelText and answer the URLs the link action received."

	| opened renderer document label word start before after position |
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
	before := word screenPositionAt: anIndex - 1 - (start - word text size).
	after := word screenPositionAt: anIndex - (start - word text size).
	position := word localPointToGlobal: before + after / 2.
	label eventSimulator
		mouseDownAt: position;
		mouseUpAt: position.
	space settle.
	^ opened asArray