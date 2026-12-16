visiting
visitHeader: aHeaderBlock

	^ (self wrappingLabelWithText: (self inlineTextOf: aHeaderBlock))
		  fontSize: (self fontSizeForHeaderLevel: aHeaderBlock level);
		  yourself