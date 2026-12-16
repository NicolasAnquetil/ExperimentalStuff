instance creation
from: aString

	^ (self new: aString size)
		  replaceFrom: 1
		  to: aString size
		  with: aString
		  startingAt: 1;
		  yourself