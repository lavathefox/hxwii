package wii;

#if macro
import haxe.macro.Context;
import haxe.macro.Expr;
import haxe.io.Path;
import sys.FileSystem;

class Setup {
	public static function build():Array<Field> {
		var src = FileSystem.fullPath(Context.resolvePath("wii/Wii.hx"));
		var native = Path.normalize(Path.directory(src) + "/../../native");
		var xml = '<files id="haxe"><compilerflag value="-I$native/include" /><file name="$native/src/hxwii.cpp" /></files>';
		var cls = Context.getLocalClass().get();
		cls.meta.add(":buildXml", [macro $v{xml}], cls.pos);
		return null;
	}
}
#end
