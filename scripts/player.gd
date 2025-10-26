extends Node2D

@onready var label = $Label
@onready var label2 = $Label2
@onready var label3 = $Label3
func _ready():
	var text = ""
	text += "Cigars: %d" % global.cigar2
	text += "                  Bottles: %d\n" % global.bottle2
	text += "Paperbags: %d" % global.paperbag2
	text += "          Jugs: %d\n" % global.jug2
	text += "Plastic bags: %d" % (global.greenbag2+global.plasticbag2+global.pinkbag2)
	text += "        Foamcups: %d\n" % global.foamcup2
	text += "Forks: %d" % global.fork2
	text += "                   Glass: %d\n" % global.glass2
	text += "Straws: %d" % global.straw2
	text += "                 Wrappers: %d\n" % global.wrapper2
	text += "Cans: %d" % global.can2
	text += "                     Marine Animals: %d\n" % (global.fish2 + global.turtle2)

	label.text = text
	var text2 = "Congratulations!! "
	label2.text = text2
	var text3 = "Here is the summary of the \ntrash you collected: \n"
	label3.text = text3
