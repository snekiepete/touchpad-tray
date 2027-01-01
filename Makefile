# touchpad-tray: make install works on any distro (PREFIX, DESTDIR as usual)
PREFIX ?= /usr
DESTDIR ?=

all:

install:
	install -Dm755 touchpad-tray $(DESTDIR)$(PREFIX)/bin/touchpad-tray
	install -Dm644 -t $(DESTDIR)$(PREFIX)/share/touchpad-tray/icons icons/*.svg
	install -Dm644 VERSION $(DESTDIR)$(PREFIX)/share/kennyde/versions/touchpad-tray

uninstall:
	rm -f $(DESTDIR)$(PREFIX)/bin/touchpad-tray $(DESTDIR)$(PREFIX)/share/kennyde/versions/touchpad-tray
	rm -rf $(DESTDIR)$(PREFIX)/share/touchpad-tray

.PHONY: all install uninstall
