private
linkLabelFor: inlineElements
	"A label with the inline text of inlineElements, reacting to clicks on its links."

	^ self labelWithText: (self inlineTextOfAll: inlineElements)