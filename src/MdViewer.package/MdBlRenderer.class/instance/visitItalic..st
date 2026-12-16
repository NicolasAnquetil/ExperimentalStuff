visiting - inline elements
visitItalic: anItalicBlock

	^ (self inlineTextOf: anItalicBlock)
		  italic;
		  yourself