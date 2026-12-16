tests
isBold: aLabel
	^ (aLabel text attributesAt: 1) includes: BlFontWeightAttribute bold