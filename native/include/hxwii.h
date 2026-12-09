#ifndef HXWII_H
#define HXWII_H

#include <hxcpp.h>

namespace hxwii {
	void init();
	void print(::String text);
	void update();
	bool pressed(int button);
	bool held(int button);
	bool exitRequested();
	void vsync();
	void exit();
}

#endif
