visiting
visitHeader: aHeaderBlock

	^ (ToLabel text: (self inlineTextOf: aHeaderBlock))
		  fontSize: (self fontSizeForHeaderLevel: aHeaderBlock level);
		  yourself