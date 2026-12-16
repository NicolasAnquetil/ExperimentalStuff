helpers
fontSizeOf: aLabel

	^ ((aLabel text attributesAt: 1) detect: [ :each | each isKindOf: BlFontSizeAttribute ]) size