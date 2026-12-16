private
wrappingLabelWithText: aBlText
	"Like #labelWithText:, but filling the width of its parent: when the text is longer, its words flow onto further lines."

	| label |
	label := self labelWithText: aBlText.
	label hMatchParent.
	label innerElement hMatchParent.
	label innerElement children do: [ :each | each hMatchParent ].
	^ label