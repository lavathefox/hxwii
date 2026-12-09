#ifndef HXWII_COMPAT_H
#define HXWII_COMPAT_H

#include <hxcpp.h>

namespace hx {
	inline bool IsNull(const Dynamic &d) { return d.mPtr == 0; }
	inline bool IsNotNull(const Dynamic &d) { return d.mPtr != 0; }
	inline bool IsNull(const ::String &s) { return s.__s == 0; }
	inline bool IsNotNull(const ::String &s) { return s.__s != 0; }
	template<class T> inline bool IsNull(const ObjectPtr<T> &p) { return p.mPtr == 0; }
	template<class T> inline bool IsNotNull(const ObjectPtr<T> &p) { return p.mPtr != 0; }
	template<class T> inline bool IsNull(T *p) { return p == 0; }
	template<class T> inline bool IsNotNull(T *p) { return p != 0; }
}

#endif
