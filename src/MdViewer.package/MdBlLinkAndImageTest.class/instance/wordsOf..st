helpers
wordsOf: aLabel
	"The word elements of aLabel, in text order."

	^ aLabel innerElement allChildrenBreadthFirstSelect: [ :each | each isKindOf: ToLabelMultiLineTextElement ]