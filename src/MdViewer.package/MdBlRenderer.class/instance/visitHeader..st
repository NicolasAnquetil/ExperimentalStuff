visiting
visitHeader: aHeaderBlock

	^ (self labelWithText: (self inlineTextOf: aHeaderBlock))
		  fontSize: (self fontSizeForHeaderLevel: aHeaderBlock level);
		  yourself