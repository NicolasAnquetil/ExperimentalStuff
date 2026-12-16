visiting - inline elements
visitBold: aBoldBlock

	^ (self inlineTextOf: aBoldBlock)
		  bold;
		  yourself