import wii.Wii;
import wii.Button;

class Main {
	static function main() {
		Wii.init();
		Wii.print("Haxe no Nintendo Wii\n");
		Wii.print("Aperte A para mensagem, HOME para sair\n");
		while (!Wii.exitRequested()) {
			Wii.update();
			if (Wii.pressed(Button.A)) Wii.print("A pressionado\n");
			if (Wii.pressed(Button.HOME)) break;
			Wii.vsync();
		}
		Wii.exit();
	}
}
