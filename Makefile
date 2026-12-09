BOOKS := isles abyss last sierra
COUNTS := $(addprefix results/,$(addsuffix .dat,$(BOOKS)))
FIGURES := $(addprefix results/figure/,$(addsuffix .png,$(BOOKS)))
REPORT := report/count_report.html

.PHONY: all clean

all: $(REPORT)

$(COUNTS): results/%.dat: data/%.txt scripts/wordcount.py
	python scripts/wordcount.py --input_file=$< --output_file=$@

$(FIGURES): results/figure/%.png: results/%.dat scripts/plotcount.py
	python scripts/plotcount.py --input_file=$< --output_file=$@

$(REPORT): report/count_report.qmd $(FIGURES)
	quarto render $<

clean:
	rm -f $(COUNTS) $(FIGURES) $(REPORT)
	rm -rf report/count_report_files