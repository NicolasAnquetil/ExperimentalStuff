helpers
blockFor: aString
	^ (MdBlRenderer new renderString: aString) children first