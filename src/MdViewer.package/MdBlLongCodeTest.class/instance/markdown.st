fixtures
markdown
	"A code block with a line of 150 characters (wider than the viewer), then enough paragraphs to make the viewer scroll vertically."

	^ String streamContents: [ :s |
			  s
				  nextPutAll: '```';
				  cr;
				  nextPutAll: 'start ';
				  nextPutAll: (String new: 150 withAll: $x);
				  nextPutAll: ' theEnd';
				  cr;
				  nextPutAll: '```';
				  cr;
				  cr.
			  1 to: 80 do: [ :i |
					  s << 'filler paragraph ' << i printString.
					  s
						  cr;
						  cr ] ]