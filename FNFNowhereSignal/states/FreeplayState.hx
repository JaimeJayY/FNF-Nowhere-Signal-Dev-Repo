// script by superkoolraven and edited by slenderman
import funkin.menus.FreeplayState;
import funkin.backend.chart.Chart;
import haxe.io.Path;
import openfl.text.TextField;
import flixel.FlxState;
import flixel.addons.display.FlxGridOverlay;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import lime.utils.Assets;
import funkin.game.HealthIcon;
import funkin.savedata.FunkinSave;
import haxe.Json;
import funkin.backend.system.Controls;
import flixel.FlxCamera;


var songL:FlxTypedGroup<FlxText> = [];

function create() {
	canSelect = false;

	uiCamera = new FlxCamera(0, 0, 1280, 720);
	uiCamera.bgColor = FlxColor.TRANSPARENT;
	FlxG.cameras.add(uiCamera, false);

	for (i in 0...songs.length)
		{
			var text = new FlxText();
			text.text = songs[i].displayName;
			text.color = FlxColor.GREEN;
			text.size = 53;
			text.screenCenter();
			text.y = (140 * i) + 30;
			text.cameras = [uiCamera];
			songL.push(text);
			add(text);
		}
}

function postCreate() {
	for (item in grpSongs.members) item.alpha = 0;
	for (i in 0...iconArray.length)	iconArray[i].alpha = 0;
}


function update() {
	if (controls.UP_P) changeSelection(-1);
	if (controls.DOWN_P) changeSelection(1);
	if (controls.LEFT_P) changeDiff(-1);
	if (controls.RIGHT_P) changeDiff(1);

	if (FlxG.keys.justPressed.TAB) {
	changeCoopMode(1);
	}

	for (i in 0...songL.length) {
		songL[i].alpha = 0.6;
		songL[curSelected].alpha = 1;
	}
	uiCamera.follow(songL[curSelected], 0.5);
}