helpers
urlsOpenedByClickingCharacter: anIndex of: aLabelText in: aMicrodownString
	"Render aMicrodownString, click the label whose text is aLabelText on its character number anIndex and answer the URLs the link action received."

	| opened renderer document label inner position |
	opened := OrderedCollection new.
	renderer := MdBlRenderer new.
	renderer linkAction: [ :url | opened add: url ].
	document := renderer renderString: aMicrodownString.
	self layOut: document.
	label := (document allChildrenBreadthFirstSelect: [ :each | each isKindOf: ToLabel ]) detect: [ :each |
		         each text asString = aLabelText ].
	inner := label innerElement.
	position := inner localPointToGlobal: (inner screenPositionAt: anIndex) + (2 @ 0).
	label eventSimulator
		mouseDownAt: position;
		mouseUpAt: position.
	space settle.
	^ opened asArray