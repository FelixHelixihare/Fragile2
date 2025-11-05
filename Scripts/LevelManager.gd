extends Node

#LEVEL MANAGER
const oldLevels = {
	"hiddenDriveway" = [
		[8,3.0,[
			[["grunt",10,{"speed":64,"wordType":"specialGibb","wordDifficulty":3,"wordTags":["simpleMiddleLeft"]}]],
			[["grunt",10,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["simpleMiddleLeft"]}]],
			[["grunt",6,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["simpleMiddleLeft"]}],
			 ["grunt",6,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["simpleLettersMiddleRight"]}]],
			[["grunt",6,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["middleLeft"]}],
			 ["grunt",6,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["lettersMiddleRight"]}],
			 ["wizard",1,{"speed":64,"longitude":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["middleLeft"],"otherType":"specialGibb","otherDifficulty":4,"otherTags":["lettersMiddleRight"]}]],
			[["grunt",15,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["middleLeft","lettersMiddleRight"]}]],
		]]
	],
	"desolateCourtyard" = [
		[8,3.0,[
			[["grunt",10,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["middleLeft"]}]],
			[["grunt",10,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["topLeft"]}]],
			[["grunt",10,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["bottomLeft"]}]],
			[["grunt",4,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["middleLeft"]}],
			 ["grunt",4,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["topLeft"]}],
			 ["grunt",4,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["bottomLeft"]}],
			 ["wizard",1,{"speed":64,"longitude":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["middleLeft","topLeft","bottomLeft"],"otherType":"specialGibb","otherDifficulty":4,"otherTags":["middleLeft","topLeft","bottomLeft"]}]],
			[["grunt",15,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["middleLeft","topLeft","bottomLeft"]}]]
		]]
	],
	"suspiciousClearing" = [
		
	],
	"provingGrounds" = [
		
	],
	"abandonedLobby" = [
		[5, 3.0,[
			[["grunt",10,{"speed" : 64}]],
			[["grunt",12,{"speed" : 64}]],
			[["grunt",6,{"speed" : 64}],
			 ["grunt",6,{"speed" : 72}]],
			[["grunt",6,{"speed" : 64}],
			 ["grunt",6,{"speed" : 72}],
			 ["grunt",6,{"speed" : 96}]],
			[["grunt",10,{"speed" : 64}],
			 ["grunt",6,{"speed" : 72}],
			 ["grunt",6,{"speed" : 96}]],
			]
		]
	],
	"overgrownGreenhouse" = [
		[5,3.0,[
			[["wizard",6,{"speed" : 48,"longitude" : 48}],
			 ["grunt",4,{"speed" : 64}]],
			[["wizard",8,{"speed" : 48,"longitude" : 48}],
			 ["grunt",4,{"speed" : 64}]],
			[["wizard",6,{"speed" : 48,"longitude" : 48}],
			 ["grunt",4,{"speed" : 64}],
			 ["grunt",4,{"speed" : 64,"amplitude" : 64}]],
			[["wizard",4,{"speed" : 48,"longitude" : 48}],
			 ["wizard",4,{"speed" : 64,"longitude" : 64}],
			 ["grunt",4,{"speed" : 64,"amplitude" : 64}]],
			[["wizard",4,{"speed" : 48,"longitude" : 48}],
			 ["wizard",4,{"speed" : 64,"longitude" : 64}],
			 ["grunt",4,{"speed" : 64,"amplitude" : 64}],
			 ["wizard",1,{"speed" : 96,"longitude" : 96}]]
		]]
	],
	"darkHalls" = [
		[5, 3.0, [
			[["grunt",6,{"speed" : 64}],
			 ["grunt",4,{"speed" : 64,"crawlerRatio" : 0.8,"crawlerSpeedRatio":0.8}]],
			[["grunt",6,{"speed" : 64,"crawlerRatio" : 0.8,"crawlerSpeedRatio":0.8}],
			 ["grunt",6,{"speed" : 64}]],
			[["grunt",6,{"speed" : 64,"crawlerRatio" : 0.8,"crawlerSpeedRatio":0.8}],
			 ["grunt",4,{"speed" : 96}],
			 ["wizard",1,{"speed" : 32,"longitude" : 32}]],
			[["grunt",6,{"speed" : 64,"crawlerRatio" : 0.8,"crawlerSpeedRatio":0.8}],
			 ["grunt",6,{"speed" : 96}],
			 ["wizard",1,{"speed" : 32}]],
			[["grunt",6,{"speed" : 64,"crawlerRatio" : 0.8,"crawlerSpeedRatio":0.8}],
			 ["grunt",6,{"speed" : 96}],
			 ["wizard",1,{"speed" : 32,"crawlerRatio" : 0.5,"crawlerSpeedRatio":0.8}]]
		]]
	],
	"dustyStoreroom" = [
		[5,3.0,[
			[["grunt",6,{"speed" : 64}],
			 ["grunt",4,{"speed" : 48,"HP" : 2}]],
			[["grunt",6,{"speed" : 64}],
			 ["grunt",6,{"speed" : 48,"HP" : 2}]],
			[["grunt",6,{"speed" : 64,"amplitude" : 64}],
			 ["grunt",6,{"speed" : 48,"HP" : 2}],
			 ["grunt",2,{"speed" : 96}]],
			[["grunt",4,{"speed" : 64,"amplitude" : 64}],
			 ["grunt",4,{"speed" : 64}],
			 ["grunt",6,{"speed" : 48,"HP" : 2}],
			 ["grunt",2,{"speed" : 96}]],
			[["grunt",4,{"speed" : 64,"amplitude" : 64}],
			 ["grunt",4,{"speed" : 64}],
			 ["grunt",4,{"speed" : 48,"HP" : 2}],
			 ["grunt",4,{"speed" : 48,"HP" : 2,"amplitude" : 64}]],
		]]
	],
	"forsakenLaboratory" = [
		#ROUND 1 // BLANKS, RESPITE, WAVES[[TYPE,QUANTITY,CHARACTERISTICS]]
		[5, 3.0, [
			[["grunt",10,{"speed" : 64}]],
			[["grunt",8,{"speed" : 64}],
			 ["grunt",4,{"speed" : 64, "amplitude" : 64}]],
			[["grunt",8,{"speed" : 64}],
			 ["grunt",4,{"speed" : 64, "amplitude" : 64}],
			 ["wizard",4,{"speed" : 64,"longitude" : 64}]],
			[["grunt",4,{"speed" : 64}],
			 ["grunt",4,{"speed" : 64,"amplitude" : 64}],
			 ["grunt",4,{"speed" : 96}],
			 ["wizard",3,{"speed" : 64,"longitude" : 64}]],
			[["wizard",10,{"speed" : 64,"longitude" : 64}]],
			[["grunt",8,{"speed" : 64}],
			 ["grunt",2,{"speed" : 64,"HP" : 2}],
			 ["wizard",6,{"speed" : 64,"longitude" : 64}]],
			[["grunt",4,{"speed" : 48,"HP" : 2}],
			 ["grunt",2,{"speed" : 48,"HP" : 2,"amplitude" : 64}],
			 ["grunt",4,{"speed" : 96}],
			 ["wizard",4,{"speed" : 64,"longitude" : 64}]],
			[["grunt",6,{"speed" : 64,"HP" : 2}],
			 ["grunt",4,{"speed" : 48,"HP" : 2,"amplitude" : 64,"Yfrequency" : 0.75}],
			 ["wizard",4,{"speed" : 64,"longitude" : 64}]],
			[["grunt",5,{"speed" : 64,"HP" : 2}],
			 ["grunt",10,{"speed" : 80}]],
			[["grunt",6,{"speed" : 64}],
			 ["grunt",4,{"speed" : 48}],
			 ["wizard",4,{"speed" : 64,"longitude" : 64}],
			 ["wizard",1,{"speed" : 48,"longitude" : 64,"HP" : 2}]]
			]
		]
	],
	"brokenTestChambers" = [
		[0, 3.0,[[["luis",1,{}]]]
		]
	]}

var levelScores = {
#	"abandonedLobby":-9999
	}
const levelReqs = {
#	"abandonedLobby" : [],
#	"hiddenDriveway" : ["score","abandonedLobby",0],
#	"desolateCourtyard" : ["score","hiddenDriveway",0],
#	"suspiciousClearing" : ["score","desolateCourtyard",0],
#	"dimHalls" : ["score","abandonedLobby",0],
#	"overgrownConservatory" : ["score","dimHalls",0],
#	"secretSolarium" : ["score","overgrownSolarium",0],
#	"dustyStorage" : ["score","dimHalls",0],
#	"rattyCellar" : ["score","dustyStorage",0],
#	"animalContainment" : ["score","rattyCellar",0],
#	"trashDisposal" : ["score","dustyStorage",0],
#	"decontaminationRoom" : ["LOGIC","OR",["score","trashDisposal",0],["score","animalContainment",0]],
#	"forsakenLaboratory" : ["score","decontaminationChamber",0],
}

func checkLevelReqs(r : Array):
	if r.is_empty(): return true
	if r[0] == "score":
		if !levelScores.has(r[1]): return false
		if levelScores[r[1]] < r[2]: return false
		return true
	if r[0] == "LOGIC":
		var l0 = checkLevelReqs(r[2])
		var l1 = checkLevelReqs(r[3])
		match r[1]:
			"OR" : return l0 || l1
			"AND": return l0 && l1
			"NOT": return !l0
	return true

const levels = {
	"abandonedLobby" : [[5,1.0,[
		[["grunt",10,{"speed":64}]],
		[["grunt",16,{"speed":64}]],
		[["grunt",8,{"speed":64}],
		 ["grunt",8,{"speed":48}]],
		[["grunt",6,{"speed":64}],
		 ["grunt",6,{"speed":48}],
		 ["grunt",4,{"speed":96}]],
		[["grunt",10,{"speed":64}],
		 ["grunt",6,{"speed":48}],
		 ["grunt",4,{"speed":98}]]
	]]],
	"hiddenDriveway" : [[5,1.0,[
		[["grunt",6,{"speed":64}],
		 ["grunt",6,{"speed":128,"wordType":"gibberish","wordDifficulty":1,"value":50}]],
		[["grunt",8,{"speed":64,"wordType":"specialGibb","wordDifficulty":3,"wordTags":["simpleMiddleLeft","simpleTopLeft","simpleBottomLeft"]}],
		 ["grunt",4,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["simpleMiddleLeft","simpleTopLeft","simpleBottomLeft"],"value":50}]],
		[["grunt",4,{"speed":64,"wordType":"specialGibb","wordDifficulty":3,"wordTags":["simpleMiddleLeft","simpleTopLeft","simpleBottomLeft"]}],
		 ["grunt",6,{"speed":48,"wordType":"specialGibb","wordDifficulty":3,"wordTags":["simpleMiddleLeft","simpleTopLeft","simpleBottomLeft"]}],
		 ["grunt",6,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["simpleMiddleLeft","simpleTopLeft","simpleBottomLeft"],"value":50}]],
		[["grunt",6,{"speed":64,"wordType":"specialGibb","wordDifficulty":3,"wordTags":["simpleMiddleLeft","simpleTopLeft","simpleBottomLeft"]}],
		 ["grunt",6,{"speed":48,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["simpleMiddleLeft","simpleTopLeft","simpleBottomLeft"]}],
		 ["grunt",6,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["simpleMiddleLeft","simpleTopLeft","simpleBottomLeft"],"value":50}]],
		[["grunt",16,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["simpleMiddleLeft","simpleTopLeft","simpleBottomLeft"],"value":50}]],
		[["grunt",8,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["simpleMiddleLeft","simpleTopLeft","simpleBottomLeft"],"value":50}],
		 ["grunt",8,{"speed":64,"wordType":"specialGibb","wordDifficulty":3,"wordTags":["simpleMiddleLeft","simpleTopLeft","simpleBottomLeft"]}],
		 ["grunt",6,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["simpleMiddleLeft","simpleTopLeft","simpleBottomLeft"]}]]
	]]],
	"desolateCourtyard":[[5,1.0,[
		[["grunt",10,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["middleLeft","topLeft","bottomLeft"],"value":50}],
		 ["grunt",6,{"speed":64,"wordType":"specialGibb","wordDifficulty":3,"wordTags":["middleLeft","topLeft","bottomLeft"]}]],
		[["grunt",16,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"],"value":50}],
		 ["grunt",2,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"]}]],
		[["grunt",8,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"]}],
		 ["grunt",6,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"],"value":50}]],
		[["grunt",8,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"],"value":50}],
		 ["grunt",6,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"]}],
		 ["grunt",6,{"speed":64,"wordType":"specialGibb","wordDifficulty":3,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"]}]],
		[["grunt",20,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"],"value":50}]],
		[["grunt",16,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"],"value":50}],
		 ["grunt",6,{"speed":64,"wordType":"specialGibb","wordDifficulty":3,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"]}],
		 ["grunt",4,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"]}],
		 ["grunt",1,{"speed":48,"wordType":"specialGibb","wordDifficulty":5,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"]}]],
	]]],
	"suspiciousClearing":[[5,1.0,[
		[["grunt",16,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["middleLeft","topLeft","bottomLeft"],"value":50}],
		 ["grunt",8,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"],"value":50}]],
		[["grunt",10,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["middleLeft","topLeft","bottomLeft"],"value":50}],
		 ["grunt",6,{"speed":64,"wordType":"specialGibb","wordDifficulty":3,"wordTags":["middleLeft","topLeft","bottomLeft"]}],
		 ["grunt",6,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"],"value":50}],
		 ["grunt",6,{"speed":64,"wordType":"specialGibb","wordDifficulty":3,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"]}]],
		[["grunt",10,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["middleLeft","topLeft","bottomLeft"],"value":50}],
		 ["grunt",3,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["middleLeft","topLeft","bottomLeft"]}],
		 ["grunt",10,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"],"value":50}],
		 ["grunt",3,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"]}],
		 ["grunt",6,{"speed":64,"wordType":"gibberish","wordDifficulty":3}]],
		[["grunt",21,{"speed":64,"wordType":"gibberish","wordDifficulty":4}]],
		[["grunt",16,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["middleLeft","topLeft","bottomLeft"],"value":50}],
		 ["grunt",10,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["middleLeft","topLeft","bottomLeft"]}],
		 ["grunt",12,{"speed":128,"wordType":"specialGibb","wordDifficulty":1,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"],"value":50}],
		 ["grunt",6,{"speed":64,"wordType":"specialGibb","wordDifficulty":4,"wordTags":["lettersMiddleRight","topRight","lettersBottomRight"]}],
		 ["grunt",2,{"speed":48,"wordType":"gibberish","wordDifficulty":5}]]
	]]],
	
	"dimHalls" : [[5,1.0,[
		[["grunt",10,{"speed":64}]],
		[["grunt",12,{"speed":64}],
		 ["wizard",1,{"speed":64,"longitude":64}]],
		[["grunt",8,{"speed":64}],
		 ["grunt",6,{"speed":48}],
		 ["wizard",2,{"speed":64,"longitude":64}]],
		[["grunt",10,{"speed":64}],
		 ["grunt",6,{"speed":48}],
		 ["grunt",4,{"speed":96}],
		 ["wizard",2,{"speed":64,"longitude":64}]],
		[["wizard",6,{"speed":64,"longitude":64}],
		 ["grunt",10,{"speed":64}],
		 ["grunt",4,{"speed":96}]]
	]]],
	"overgrownConservatory" : [[10,1.0,[
		[["wizard",10,{"speed":64,"longitude":64}]],
		[["wizard",10,{"speed":64,"longitude":64}],
		 ["grunt",6,{"speed":64}]],
		[["wizard",10,{"speed":64,"longitude":64}],
		 ["grunt",8,{"speed":64}]],
		[["wizard",12,{"speed":64,"longitude":64}],
		 ["grunt",2,{"speed":64}],
		 ["grunt",2,{"speed":64,"amplitude":64}]],
		[["wizard",10,{"speed":64,"longitude":64}],
		 ["grunt",2,{"speed":96}],
		 ["grunt",4,{"speed":64,"amplitude":64}]],
		[["wizard",12,{"speed":64,"longitude":64}],
		 ["grunt",6,{"speed":64}],
		 ["grunt",6,{"speed":64,"amplitude":64}]],
	]]],
	"secretSolarium" : [[10,1.0,[
		[["grunt",1,{"speed":64,"longitude":64,"amplitude":64,"Xfrequency":2.0,"Yfrequency":2.0,"wordDifficulty":1,"value":200}],
		 ["wizard",8,{"speed":64,"longitude":64}]],
		[["grunt",1,{"speed":64,"longitude":64,"amplitude":64,"Xfrequency":4.0,"Yfrequency":2.0,"wordDifficulty":1,"value":200}],
		 ["wizard",8,{"speed":64,"longitude":64}],
		 ["grunt",6,{"speed":128,"wordType":"gibberish","wordDifficulty":1,"value":50}]],
		[["grunt",1,{"speed":64,"longitude":64,"amplitude":64,"Xfrequency":2.0,"Yfrequency":2.0,"wordDifficulty":1,"value":50}],
		 ["wizard",10,{"speed":64,"longitude":64}],
		 ["grunt",4,{"speed":128,"wordType":"gibberish","wordDifficulty":1,"value":50}]],
		[["grunt",1,{"speed":64,"longitude":64,"amplitude":64,"Xfrequency":4.0,"Yfrequency":2.0,"wordDifficulty":1,"value":200}],
		 ["grunt",1,{"speed":64,"longitude":64,"amplitude":64,"Xfrequency":8.0,"Yfrequency":2.0,"wordDifficulty":1,"value":200}],
		 ["wizard",12,{"speed":64,"longitude":64}],
		 ["grunt",8,{"speed":128,"wordType":"gibberish","wordDifficulty":1,"value":50}]],
		[["grunt",1,{"speed":64,"longitude":64,"amplitude":64,"Xfrequency":2.0,"Yfrequency":2.0,"HP":2,"wordDifficulty":1,"value":200}],
		 ["wizard",8,{"speed":64,"longitude":64}],
		 ["grunt",16,{"speed":128,"wordType":"gibberish","wordDifficulty":1,"value":50}]],
	]]],
	
	"dustyStorage" : [[5,1.0,[
		[["grunt",8,{"speed":64}],
		 ["grunt",4,{"speed":48}],
		 ["wizard",1,{"speed":64,"longitude":64}]],
		[["grunt",10,{"speed":64}],
		 ["grunt",6,{"speed":48}],
		 ["grunt",4,{"speed":64,"amplitude":64}]],
		[["grunt",8,{"speed":64}],
		 ["grunt",2,{"speed":96}],
		 ["grunt",8,{"speed":64,"amplitude":64}]],
		[["grunt",6,{"speed":64}],
		 ["grunt",4,{"speed":96}],
		 ["grunt",10,{"speed":64,"amplitude":64}]],
		[["grunt",8,{"speed":64,"amplitude":64}],
		 ["grunt",6,{"speed":64,"amplitude":64,"isInverted":true}],
		 ["grunt",6,{"speed":64}],
		 ["wizard",2,{"speed":64,"longitude":64}]]
	]]],
	"trashDisposal" : [[5,1.0,[
		[["grunt",10,{"speed":64}],
		 ["grunt",2,{"speed":64,"amplitude":64}],
		 ["grunt",1,{"speed":48,"HP":2,"value":200}]],
		[["grunt",8,{"speed":64}],
		 ["grunt",6,{"speed":64,"amplitude":64}],
		 ["grunt",6,{"speed":48,"HP":2,"value":200}]],
		[["grunt",6,{"speed":64}],
		 ["grunt",6,{"speed":64,"amplitude":64}],
		 ["grunt",6,{"speed":96}],
		 ["grunt",6,{"speed":48,"HP":2,"value":200}]],
		[["grunt",16,{"speed":48,"HP":2,"value":200}]],
		[["grunt",8,{"speed":64}],
		 ["grunt",4,{"speed":64,"amplitude":64}],
		 ["grunt",6,{"speed":96}],
		 ["grunt",10,{"speed":48,"HP":2,"value":200}]]
	]]],
	"rattyCellar" : [[8,1.0,[
		[["grunt",10,{"speed":64}],
		 ["grunt",6,{"speed":48,"crawlerRatio":0.8,"crawlerSpeedRatio":1.33,"value":125}]],
		[["grunt",8,{"speed":64}],
		 ["grunt",8,{"speed":48,"crawlerRatio":0.8,"crawlerSpeedRatio":1.33,"value":125}],
		 ["wizard",2,{"speed":64,"longitude":64}]],
		[["grunt",8,{"speed":64}],
		 ["grunt",8,{"speed":48,"crawlerRatio":0.8,"crawlerSpeedRatio":1.33,"value":125}],
		 ["grunt",4,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8,"value":125}],
		 ["wizard",2,{"speed":64,"longitude":64}]],
		[["grunt",10,{"speed":128,"wordType":"gibberish","wordDifficulty":1}],
		 ["grunt",6,{"speed":48,"crawlerRatio":0.8,"crawlerSpeedRatio":1.33,"value":125}],
		 ["grunt",6,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8,"value":125}],
		 ["wizard",1,{"speed":64,"longitude":64}]],
		[["grunt",4,{"speed":128,"wordType":"gibberish","wordDifficulty":1,"value":50}],
		 ["grunt",10,{"speed":48,"crawlerRatio":0.8,"crawlerSpeedRatio":1.33,"value":125}],
		 ["grunt",8,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8,"value":125}],
		 ["wizard",4,{"speed":64,"longitude":64}]]
	]]],
	"animalContainment" : [[8,1.0,[
		[["grunt",6,{"speed":128,"wordType":"gibberish","wordDifficulty":1}],
		 ["grunt",4,{"speed":96,"wordType":"gibberish","wordDifficulty":1,"HP":2,"value":75}],
		 ["grunt",6,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8,"value":125}]],
		[["wizard",2,{"speed":64,"longitude":64}],
		 ["grunt",6,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8,"value":125}],
		 ["grunt",4,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8,"amplitude":64,"value":125}],
		 ["grunt",6,{"speed":96,"wordType":"gibberish","wordDifficulty":1,"HP":2,"value":75}]],
		[["wizard",2,{"speed":64,"longitude":64}],
		 ["wizard",2,{"speed":64,"longitude":64,"crawlerRatio":0.8,"value":175}],
		 ["grunt",6,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8,"value":125}],
		 ["grunt",6,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8,"amplitude":64,"value":125}],
		 ["grunt",3,{"speed":96,"wordType":"gibberish","wordDifficulty":1,"HP":2,"value":75}]],
		[["wizard",6,{"speed":48,"longitude":64,"crawlerRatio":0.8,"value":175}],
		 ["grunt",12,{"speed":128,"wordType":"gibberish","wordDifficulty":1,"HP":2}]],
		[["wizard",4,{"speed":64,"longitude":64,"crawlerRatio":0.8,"value":175}],
		 ["grunt",10,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8,"value":125}],
		 ["grunt",8,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8,"amplitude":64,"value":125}],
		 ["grunt",4,{"speed":96,"wordType":"gibberish","wordDifficulty":1,"HP":2,"value":75}]],
	]]],
	
	"decontaminationRoom" : [[10,1.0,[
		[["grunt",8,{"speed":64}],
		 ["grunt",6,{"speed":64,"amplitude":64}],
		 ["grunt",6,{"speed":96}],
		 ["wizard",4,{"speed":64,"longitide":64}]],
		[["grunt",8,{"speed":64}],
		 ["grunt",6,{"speed":64,"amplitude":64}],
		 ["grunt",4,{"speed":64,"HP":2,"value":200}],
		 ["grunt",2,{"speed":64,"amplitude":64,"HP":2,"value":200}],
		 ["wizard",2,{"speed":64,"longitude":64}]],
		[["grunt",8,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8,"value":125}],
		 ["grunt",8,{"speed":64}],
		 ["grunt",6,{"speed":64,"amplitude":64,"HP":2,"value":200}],
		 ["wizard",2,{"speed":64,"longitude":64}]],
		[["grunt",8,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8,"value":125}],
		 ["grunt",6,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8,"amplitude":64,"value":125}],
		 ["grunt",6,{"speed":128,"wordType":"gibberish","wordDifficulty":1,"value":50}],
		 ["wizard",2,{"speed":64,"longitude":64}]],
		[["grunt",20,{"speed":128,"wordType":"gibberish","wordDifficulty":1,"value":50}],
		 ["wizard",4,{"speed":32,"longitude":64,"Xfrequency":0.5}]],
		[["grunt",4,{"speed":64}],
		 ["grunt",2,{"speed":64,"HP":2}],
		 ["grunt",4,{"speed":64,"amplitude":64}],
		 ["grunt",2,{"speed":64,"amplitude":64,"HP":2,"value":200}],
		 ["grunt",6,{"speed":128,"wordType":"gibberish","wordDifficulty":1,"value":50}],
		 ["wizard",6,{"speed":64,"longitude":64}]],
		[["grunt",6,{"speed":64,"HP":2,"value":200}],
		 ["grunt",4,{"speed":64,"amplitude":64,"HP":2,"value":200}],
		 ["grunt",4,{"speed":32,"crawlerRatio":0.8,"crawlerSpeedRatio":3.0,"value":125}],
		 ["grunt",10,{"speed":128,"wordType":"gibberish","wordDifficulty":1,"value":50}]],
		[["wizard",8,{"speed":64,"longitude":64}],
		 ["grunt",8,{"speed":64}],
		 ["grunt",6,{"speed":64,"amplitude":64}],
		 ["grunt",6,{"speed":128,"wordType":"gibberish","wordDifficulty":1,"value":50}]],
		[["grunt",6,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8,"value":125}],
		 ["grunt",4,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8,"HP":2,"value":225}],
		 ["grunt",6,{"speed":64,"amplitude":64}],
		 ["grunt",16,{"speed":128,"wordType":"gibberish","wordDifficulty":1,"value":50}]],
		[["grunt",6,{"speed":64}],
		 ["grunt",4,{"speed":64,"amplitude":64}],
		 ["grunt",6,{"speed":64,"HP":2,"value":200}],
		 ["grunt",4,{"speed":64,"amplitude":64,"HP":2,"value":200}],
		 ["grunt",6,{"speed":64,"crawlerRatio":0.8,"crawlerSpeedRatio":0.8,"value":125}],
		 ["wizard",4,{"speed":64,"longitude":64}],
		 ["wizard",2,{"speed":64,"longitude":64,"HP":2,"value":300}]]
	]]],
	"forsakenLaboratory":[[5,1.0,[[["luis",1,{}]]]]],
	
	"grimCorridor" : [[5,3.0,[#ENEMIES
		[["grunt",4,{"speed":64},
		 ["grunt",2,{"speed":64,"amplitude":32,"Yfrequency":2}]],
		 ["grunt",3,{"speed":64,"amplitude":64,"isInverted":true}],
		 ["slime",1,{"speed":48,"longitude":48,"Xfrequency":0.75}]],
		[["grunt",4,{"speed":64}],
		 ["grunt",2,{"speed":80}],
		 ["grunt",3,{"speed":64,"amplitude":64}],
		 ["grunt",1,{"speed":64,"amplitude":64,"isInverted":true}],
		 ["slime",1,{"speed":48,"longitude":48,"Xfrequency":0.75}],
		 ["bonus",5,{"speed":128,"value":150}],
		 ["bonus",1,{"speed":128,"value":200,"effect":"Flash"}]],
		[["grunt",1,{"speed":64}],
		 ["grunt",2,{"speed":64,"amplitude":64}],
		 ["grunt",3,{"speed":64,"amplitude":64,"isInverted":true}],
		 ["grunt",3,{"speed":48,"HP":2,"value":200}],
		 ["slime",2,{"speed":48,"longitude":48,"Xfrequency":0.75}],
		 ["bonues",10,{"speed":128,"value":50}]],
		[["grunt",2,{"speed":48,"HP":2,"value":200}],
		 ["slime",1,{"speed":48,"longitude":48,"Xfrequency":0.75}],
		 ["bonus",18,{"speed":80,"value":50}],
		 ["bonus",1,{"speed":80,"value":150,"effect":"Bash"}],
		 ["bonus",1,{"speed":80,"value":150,"effect":"Flash"}]],
		[["grunt",2,{"speed":64}],
		 ["grunt",3,{"speed":64,"HP":2,"value":200}],
		 ["slime",5,{"speed":48,"longitude":48,"Xfrequency":0.75}],
		 ["bonus",3,{"speed":128,"value":50}],
		 ["bonus",1,{"speed":128,"value":150,"effect":"Flash"}]]
	],
	[#PROPS
		[
		 ["darkness",Color(0,0,0,0.5)],
		 ["lightProp",{"position":Vector2(832,320),"isDynamic":true,"isShrinking":true,"duration":20.0}],
		 ["lightProp",{"position":Vector2(192,300)}],
		]]
	]],
}
#boilingBoilers, sizzlingServers, heatSinkhole, darkHole

