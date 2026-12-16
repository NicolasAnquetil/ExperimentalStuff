private
monospaced: aBlText
	"Set the code font family on aBlText and answer it."

	^ aBlText
		  fontName: StandardFonts codeFont familyName;
		  yourself