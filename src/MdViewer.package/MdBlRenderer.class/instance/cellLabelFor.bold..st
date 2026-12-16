private
cellLabelFor: inlineElements bold: aBoolean
	"The label of a table cell, filling its grid column."

	| text |
	text := self inlineTextOfAll: inlineElements.
	aBoolean ifTrue: [ text bold ].
	^ (self labelWithText: text)
		  constraintsDo: [ :c | c grid horizontal specAlignment: BlGridAlignment fill ];
		  yourself