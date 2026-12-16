visiting
visitParagraph: aParagraphBlock
	"One label whose link runs react to a click. A paragraph with figures is a vertical element: the label of its text without the figures (omitted when empty), then one image per figure, in order."

	| figures texts parts |
	figures := aParagraphBlock children select: [ :each | each class = MicFigureBlock ].
	texts := aParagraphBlock children reject: [ :each | each class = MicFigureBlock ].
	figures ifEmpty: [ ^ self linkLabelFor: texts ].
	parts := OrderedCollection new.
	texts ifNotEmpty: [ parts add: (self linkLabelFor: texts) ].
	parts addAll: (figures collect: [ :each | self visit: each ]).
	^ BlElement new
		  layout: BlLinearLayout vertical;
		  constraintsDo: [ :c |
			  c horizontal matchParent.
			  c vertical fitContent ];
		  addChildren: parts;
		  yourself