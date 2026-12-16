visiting
visitTable: aTableBlock
	"A grid of labels, one per cell, in row order; the cells of the header row are bold on a light grey background and every cell fills its column, which is as wide as its widest cell. A one pixel grey line, spanning all columns, separates each pair of adjacent rows."

	| grid columnCount |
	columnCount := aTableBlock rows first size.
	grid := BlElement new
		        layout: (BlGridLayout horizontal columnCount: columnCount);
		        constraintsDo: [ :c |
				        c horizontal fitContent.
				        c vertical fitContent ];
		        yourself.
	aTableBlock rows withIndexDo: [ :row :index |
			| isHeader |
			isHeader := aTableBlock hasHeader and: [ index = 1 ].
			index > 1 ifTrue: [ grid addChild: (self rowSeparatorSpanning: columnCount) ].
			grid addChildren: (row collect: [ :cell |
						 | label |
						 label := self cellLabelFor: cell bold: isHeader.
						 isHeader ifTrue: [ label background: Color veryVeryLightGray ].
						 label ]) ].
	^ grid