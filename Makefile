CC=gcc
CFLAGS=-Wall -O2
TARGET=myprinter_filter

all: $(TARGET)

$(TARGET): src/myprinter_filter.c
	$(CC) $(CFLAGS) -o $(TARGET) src/myprinter_filter.c

install:
	mkdir -p $(DESTDIR)/usr/lib/cups/filter
	mkdir -p $(DESTDIR)/usr/share/ppd
	cp $(TARGET) $(DESTDIR)/usr/lib/cups/filter/
	cp ppd/myprinter.ppd $(DESTDIR)/usr/share/ppd/

clean:
	rm -f $(TARGET)
