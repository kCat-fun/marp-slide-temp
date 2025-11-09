# Makefile for building Marp slides inside docker-compose

SLIDE ?= slide.md
OUTDIR ?= dist
SERVICE := marp
THEME ?= custom.css

.PHONY: all pdf html serve clean build-image help

help: ## ヘルプを表示
	@echo "Marp スライド作成環境"
	@echo ""
	@echo "使い方:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  make %-15s %s\n", $$1, $$2}'

all: pdf html ## PDFとHTMLの両方を生成

build-image: ## Dockerイメージをビルド
	docker compose build --pull --no-cache $(SERVICE)

# Build PDF (output to dist/)
pdf: $(OUTDIR) ## PDFファイルを生成 (例: make pdf SLIDE=slides.md)
	chmod 777 $(OUTDIR)
	docker compose run --rm $(SERVICE) $(SLIDE) --theme $(THEME) --html -o $(OUTDIR)/$(basename $(notdir $(SLIDE))).pdf --allow-local-files

# Build HTML (single-file HTML)
html: $(OUTDIR) ## HTMLファイルを生成 (例: make html SLIDE=slides.md)
	chmod 777 $(OUTDIR)
	docker compose run --rm $(SERVICE) $(SLIDE) --theme $(THEME) --html -o $(OUTDIR)/$(basename $(notdir $(SLIDE))).html --allow-local-files

# Serve with live preview on host port 8080
serve: ## リアルタイムプレビューを起動 (例: make serve PORT=8080)
	docker compose run --rm -p 8080:8080 $(SERVICE) --server . --theme $(THEME) --html --allow-local-files --port 8080

# Stop all running marp-cli containers
stop: ## Dockerコンテナを停止
	docker ps -q --filter "ancestor=local/marp-cli:latest" | xargs -r docker stop

# Clean generated files
clean: ## 生成されたファイルを削除
	rm -rf $(OUTDIR)

# ensure output directory exists
$(OUTDIR):
	mkdir -p $(OUTDIR)