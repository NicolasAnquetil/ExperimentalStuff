visiting - inline elements
visitMathInline: aMathInlineBlock
	"The LaTeX source in the code font (no LaTeX rendering)."

	^ self monospaced: aMathInlineBlock bodyString asRopedText