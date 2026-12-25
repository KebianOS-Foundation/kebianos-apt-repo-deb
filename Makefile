.PHONY: build clean

# Copia las fuentes a build/ y compila ahi
build:
	mkdir -p build
	cp -r debian etc usr build/
	cd build && debuild -us -uc -b

# Borra lo generado
clean:
	rm -rf build *.build* *.changes *.deb
