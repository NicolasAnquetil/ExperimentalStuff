visiting
visitQuote: aQuoteBlock

	^ (self labelWithText: (self inlineTextOf: aQuoteBlock))
		  padding: (BlInsets left: self quoteIndentation);
		  yourself