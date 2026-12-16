fixtures
markdown

	^ String streamContents: [ :s |
			  s
				  nextPutAll: 'paraMarker first paragraph';
				  cr;
				  cr;
				  nextPutAll: '- item one';
				  cr;
				  nextPutAll: '- item two';
				  cr;
				  cr;
				  nextPutAll: '| head1 | head2 |';
				  cr;
				  nextPutAll: '|---|---|';
				  cr;
				  nextPutAll: '| cellMarker | other |';
				  cr;
				  cr;
				  nextPutAll: '```';
				  cr;
				  nextPutAll: 'codeMarker := 1.';
				  cr;
				  nextPutAll: '```';
				  cr;
				  cr.
			  1 to: 80 do: [ :i |
					  s << 'filler paragraph ' << i printString.
					  s
						  cr;
						  cr ] ]