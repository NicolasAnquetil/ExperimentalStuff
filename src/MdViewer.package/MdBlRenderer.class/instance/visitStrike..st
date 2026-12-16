visiting - inline elements
visitStrike: aStrikeBlock

	^ (self inlineTextOf: aStrikeBlock)
		  lineThroughDo: [ :decoration | decoration ];
		  yourself