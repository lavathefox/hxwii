package wii;

import sys.FileSystem;
import sys.io.File;

class Run {
	static function main() {
		var args = Sys.args();
		var cwd = args.pop();
		Sys.setCwd(cwd);
		var cmd = args.length > 0 ? args.shift() : "help";
		switch (cmd) {
			case "doctor": doctor();
			case "setup": setup();
			case "build": build(args);
			case "init": init(args.length > 0 ? args[0] : "WiiApp");
			default: help();
		}
	}

	static function help() {
		Sys.println("wii-haxe 0.1.0");
		Sys.println("  haxelib run wii-haxe doctor");
		Sys.println("  haxelib run wii-haxe setup");
		Sys.println("  haxelib run wii-haxe init <name>");
		Sys.println("  haxelib run wii-haxe build [build.hxml]");
	}

	static function libPath(name:String):String {
		var p = new sys.io.Process("haxelib", ["libpath", name]);
		var out = StringTools.trim(p.stdout.readAll().toString());
		p.close();
		return out.split("\n")[0];
	}

	static function devkitpro():String {
		var d = Sys.getEnv("DEVKITPRO");
		return d != null && d != "" ? d : "/opt/devkitpro";
	}

	static function has(cmd:String):Bool {
		return Sys.command(Sys.systemName() == "Windows" ? 'where $cmd >NUL 2>&1' : 'command -v $cmd >/dev/null 2>&1') == 0;
	}

	static function doctor() {
		var dk = devkitpro();
		var ppc = dk + "/devkitPPC/bin/powerpc-eabi-g++" + (Sys.systemName() == "Windows" ? ".exe" : "");
		Sys.println("DEVKITPRO: " + dk + (FileSystem.exists(dk) ? " [ok]" : " [missing]"));
		Sys.println("devkitPPC: " + (FileSystem.exists(ppc) ? "[ok]" : "[missing]"));
		Sys.println("libogc: " + (FileSystem.exists(dk + "/libogc/include/gccore.h") ? "[ok]" : "[missing]"));
		Sys.println("elf2dol: " + (FileSystem.exists(dk + "/tools/bin/elf2dol") || FileSystem.exists(dk + "/tools/bin/elf2dol.exe") ? "[ok]" : "[missing]"));
		Sys.println("hxcpp: " + (libPath("hxcpp") != "" ? "[ok]" : "[missing]"));
		Sys.println("haxe: " + (has("haxe") ? "[ok]" : "[missing]"));
	}

	static function setup() {
		var hx = libPath("hxcpp");
		var me = libPath("wii-haxe");
		if (hx == "" || me == "") {
			Sys.println("hxcpp or wii-haxe not found in haxelib");
			Sys.exit(1);
		}
		var dir = haxe.io.Path.addTrailingSlash(hx) + "toolchain";
		var dst = dir + "/wii-toolchain.xml";
		var native = haxe.io.Path.normalize(haxe.io.Path.addTrailingSlash(me) + "native");
		var xml = StringTools.replace(File.getContent(haxe.io.Path.addTrailingSlash(me) + "toolchain/wii-toolchain.xml"), "@WII_NATIVE@", native);
		var compat = !containsText(haxe.io.Path.addTrailingSlash(hx) + "include", "IsNull(");
		xml = StringTools.replace(xml, "@WII_COMPAT_FLAG@", compat ? '<flag value="-include" /><flag value="' + native + '/include/hxwii_compat.h" />' : "");
		if (compat) Sys.println("hxcpp has no hx::IsNull, compat header enabled");
		File.saveContent(dst, xml);
		Sys.println("toolchain installed at " + dst);
	}

	static function init(name:String) {
		var me = libPath("wii-haxe");
		var src = haxe.io.Path.addTrailingSlash(me) + "template/";
		if (!FileSystem.exists(name)) FileSystem.createDirectory(name);
		if (!FileSystem.exists(name + "/src")) FileSystem.createDirectory(name + "/src");
		File.copy(src + "build.hxml", name + "/build.hxml");
		File.copy(src + "Main.hx", name + "/src/Main.hx");
		Sys.println("project created in " + name);
	}

	static function build(args:Array<String>) {
		var hxml = args.length > 0 ? args[0] : "build.hxml";
		if (!FileSystem.exists(hxml)) {
			Sys.println(hxml + " not found");
			Sys.exit(1);
		}
		var code = Sys.command("haxe", [hxml]);
		if (code != 0) Sys.exit(code);
		var dk = devkitpro();
		var elf = findElf("bin");
		if (elf == null) {
			Sys.println("no .elf found in bin/");
			Sys.exit(1);
		}
		var dol = elf.substr(0, elf.length - 4) + ".dol";
		Sys.exit(Sys.command(dk + "/tools/bin/elf2dol", [elf, dol]));
	}

	static function containsText(dir:String, needle:String):Bool {
		if (!FileSystem.exists(dir)) return false;
		for (f in FileSystem.readDirectory(dir)) {
			var p = dir + "/" + f;
			if (FileSystem.isDirectory(p)) {
				if (containsText(p, needle)) return true;
			} else if (StringTools.endsWith(f, ".h") && File.getContent(p).indexOf(needle) != -1) return true;
		}
		return false;
	}

	static function findElf(dir:String):String {
		if (!FileSystem.exists(dir)) return null;
		for (f in FileSystem.readDirectory(dir)) {
			var p = dir + "/" + f;
			if (FileSystem.isDirectory(p)) {
				var r = findElf(p);
				if (r != null) return r;
			} else if (StringTools.endsWith(f, ".elf")) return p;
		}
		return null;
	}
}
