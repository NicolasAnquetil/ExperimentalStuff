visiting
visitQuote: aQuoteBlock

	^ (ToLabel text: (self inlineTextOf: aQuoteBlock))
		  padding: (BlInsets left: self quoteIndentation);
		  yourself