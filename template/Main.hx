import wii.Wii;
import wii.Button;

class Main {
	static function main() {
		Wii.init();
		Wii.print("Haxe on Nintendo Wii\n");
		Wii.print("Press A to print, HOME to exit\n");
		while (!Wii.exitRequested()) {
			Wii.update();
			if (Wii.pressed(Button.A)) Wii.print("A pressed\n");
			if (Wii.pressed(Button.HOME)) break;
			Wii.vsync();
		}
		Wii.exit();
	}
}
