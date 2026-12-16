instance creation
newOnString: aString withTitle: aTitle

	^ self new
		  title: aTitle;
		  markdown: aString;
		  yourself