import funkin.backend.utils.NativeAPI;
import lime.graphics.Image;
import funkin.backend.system.Main;
import funkin.backend.utils.ShaderResizeFix;
import funkin.menus.BetaWarningState;
import funkin.editors.charter.Charter;
import funkin.editors.character.CharacterEditor;
import Sys;

var redirectStates:Map<FlxState, String> = [
    TitleState => ""
];


function new()
    windowShit(1024, 768);

function destroy()
	windowShit(1280, 720);

function postStateSwitch(){
	if(FlxG.state != PlayState && !Std.isOfType(FlxG.state, Charter) && !Std.isOfType(FlxG.state, CharacterEditor))
		windowShit(1024, 768);
}

function windowShit(newWidth:Int, newHeight:Int){
	FlxG.resizeWindow(newWidth, newHeight);
	FlxG.resizeGame(newWidth, newHeight);
	FlxG.scaleMode.width = FlxG.camera.width = newWidth;
	FlxG.scaleMode.height = FlxG.camera.height = newHeight;
	ShaderResizeFix.doResizeFix = true;
	ShaderResizeFix.fixSpritesShadersSizes();
}