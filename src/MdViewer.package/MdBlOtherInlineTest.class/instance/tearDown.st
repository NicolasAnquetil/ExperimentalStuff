running
tearDown

	temporaryFiles do: [ :each | each ensureDelete ].
	super tearDown