package wii;

@:build(wii.Setup.build())
@:include("hxwii.h")
@:native("hxwii")
extern class Wii {
	@:native("hxwii::init") static function init():Void;
	@:native("hxwii::print") static function print(text:String):Void;
	@:native("hxwii::update") static function update():Void;
	@:native("hxwii::pressed") static function pressed(button:Int):Bool;
	@:native("hxwii::held") static function held(button:Int):Bool;
	@:native("hxwii::exitRequested") static function exitRequested():Bool;
	@:native("hxwii::vsync") static function vsync():Void;
	@:native("hxwii::exit") static function exit():Void;
}
