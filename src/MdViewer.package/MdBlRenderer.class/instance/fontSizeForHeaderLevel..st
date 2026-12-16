private
fontSizeForHeaderLevel: aLevel
	"Level 1 is the largest; sizes decrease by 4 per level and stop at 12."

	^ 32 - ((aLevel - 1) * 4) max: 12