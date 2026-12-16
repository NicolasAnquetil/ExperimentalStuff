visiting
visitHeader: aHeaderBlock

	^ (ToLabel text: aHeaderBlock text)
		  fontSize: (self fontSizeForHeaderLevel: aHeaderBlock level);
		  yourself