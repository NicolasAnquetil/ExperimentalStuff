initialization
initialize

	super initialize.
	linkAction := [ :url | WebBrowser openOn: url ]