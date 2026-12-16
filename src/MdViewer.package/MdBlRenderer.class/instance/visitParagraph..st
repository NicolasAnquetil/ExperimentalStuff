visiting
visitParagraph: aParagraphBlock
	"One label whose link runs react to a click. A paragraph with figures, nested ones included, is a vertical element: the label of its text without the figures (omitted when empty), then one image per figure, in order."

	| figures text parts |
	figures := self figuresIn: aParagraphBlock children.
	text := self inlineTextOf: aParagraphBlock.
	figures ifEmpty: [ ^ self wrappingLabelWithText: text ].
	parts := OrderedCollection new.
	text isEmpty ifFalse: [ parts add: (self wrappingLabelWithText: text) ].
	parts addAll: (figures collect: [ :each | self visit: each ]).
	^ BlElement new
		  layout: BlLinearLayout vertical;
		  constraintsDo: [ :c |
				  c horizontal matchParent.
				  c vertical fitContent ];
		  addChildren: parts;
		  yourself