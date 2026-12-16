helpers
wordsOf: anElement
	"The word elements of the multi-line labels under anElement, breadth first (document order inside one label)."

	^ anElement allChildrenBreadthFirstSelect: [ :each | each isKindOf: ToLabelMultiLineTextElement ]