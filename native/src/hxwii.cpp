#include <hxwii.h>
#include <gccore.h>
#include <wiiuse/wpad.h>
#include <stdio.h>
#include <stdlib.h>

static void *xfb = NULL;
static GXRModeObj *rmode = NULL;
static bool quitRequested = false;

static void onReset(u32 irq, void *ctx) { quitRequested = true; }
static void onPower() { quitRequested = true; }

namespace hxwii {
	void init() {
		VIDEO_Init();
		WPAD_Init();
		rmode = VIDEO_GetPreferredMode(NULL);
		xfb = MEM_K0_TO_K1(SYS_AllocateFramebuffer(rmode));
		console_init(xfb, 20, 20, rmode->fbWidth, rmode->xfbHeight, rmode->fbWidth * VI_DISPLAY_PIX_SZ);
		VIDEO_Configure(rmode);
		VIDEO_SetNextFramebuffer(xfb);
		VIDEO_SetBlack(FALSE);
		VIDEO_Flush();
		VIDEO_WaitVSync();
		if (rmode->viTVMode & VI_NON_INTERLACE) VIDEO_WaitVSync();
		printf("\x1b[2;0H");
		SYS_SetResetCallback(onReset);
		SYS_SetPowerCallback(onPower);
	}

	void print(::String text) {
		printf("%s", text.utf8_str());
	}

	void update() {
		WPAD_ScanPads();
	}

	bool pressed(int button) {
		return (WPAD_ButtonsDown(0) & button) != 0;
	}

	bool held(int button) {
		return (WPAD_ButtonsHeld(0) & button) != 0;
	}

	bool exitRequested() {
		return quitRequested;
	}

	void vsync() {
		VIDEO_WaitVSync();
	}

	void exit() {
		::exit(0);
	}
}
