visiting
visitCode: aCodeBlock

	^ (ToLabel text: (self monospaced: (self textFor: aCodeBlock body)))
		  background: self codeBackground;
		  padding: (BlInsets all: 8);
		  yourself