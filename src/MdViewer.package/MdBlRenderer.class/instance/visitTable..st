visiting
visitTable: aTableBlock
	"A grid of labels, one per cell, in row order; the cells of the header row are bold and every cell fills its column, which is as wide as its widest cell."

	| grid |
	grid := BlElement new
		        layout: (BlGridLayout horizontal columnCount: aTableBlock rows first size);
		        constraintsDo: [ :c |
			        c horizontal fitContent.
			        c vertical fitContent ];
		        yourself.
	aTableBlock rows withIndexDo: [ :row :index |
		grid addChildren: (row collect: [ :cell |
				 self cellLabelFor: cell bold: (aTableBlock hasHeader and: [ index = 1 ]) ]) ].
	^ grid