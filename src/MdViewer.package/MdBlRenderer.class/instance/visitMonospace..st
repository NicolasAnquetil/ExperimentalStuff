visiting - inline elements
visitMonospace: aMonospaceBlock

	^ (self inlineTextOf: aMonospaceBlock)
		  fontName: StandardFonts codeFont familyName;
		  yourself