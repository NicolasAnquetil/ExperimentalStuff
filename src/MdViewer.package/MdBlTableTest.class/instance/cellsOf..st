helpers
cellsOf: aGrid
	"The labels of the grid, in row order (the row separators are not cells)."

	^ aGrid children select: [ :each | each isKindOf: ToLabel ]