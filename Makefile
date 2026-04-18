CC      = gcc
CFLAGS  = -Wall -O2 -fopenmp
LDFLAGS = -fopenmp

TARGETS = Five_omp_count Five_omp_Gaussian

.PHONY: all clean

all: $(TARGETS)

Five_omp_count: Five_omp_count.c
	$(CC) $(CFLAGS) -o $@ $< $(LDFLAGS)

Five_omp_Gaussian: Five_omp_Gaussian.c
	$(CC) $(CFLAGS) -o $@ $< $(LDFLAGS)

clean:
	rm -f $(TARGETS)
