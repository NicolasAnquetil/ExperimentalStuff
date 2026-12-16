visiting
visitQuote: aQuoteBlock

	^ (self wrappingLabelWithText: (self inlineTextOf: aQuoteBlock))
		  padding: (BlInsets left: self quoteIndentation);
		  yourself