visiting
visitCode: aCodeBlock

	^ (ToLabel text: (self monospaced: aCodeBlock body asRopedText))
		  background: self codeBackground;
		  padding: (BlInsets all: 8);
		  yourself