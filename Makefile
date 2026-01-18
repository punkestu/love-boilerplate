clean:
	@echo "Cleaning build artifacts..."
	@rm -rf dist

build: clean
	@echo "Building love project..."
	@mkdir -p dist
	@cd src && zip -r ../dist/game.love *

build-mac: init-mac build
	@echo "Building Love2D macOS project..."
	@mkdir -p ./dist/mac
	@cp -r ./bin/love.app ./dist/mac/MyAwesomeGame.app
	@cp dist/game.love ./dist/mac/MyAwesomeGame.app/Contents/Resources/game.love

start-mac: build
	@echo "Starting Love2D game..."
	@./bin/love.app/Contents/MacOS/love dist/game.love

run-mac:
	@echo "Running Love2D game..."
	@./bin/love.app/Contents/MacOS/love src

init-mac:
	@echo "Initializing Love2D macOS project..."
	@curl -L -o love-11.5-macos.zip https://github.com/love2d/love/releases/download/11.5/love-11.5-macos.zip
	@unzip -o love-11.5-macos.zip -d bin
	@rm love-11.5-macos.zip

init-web:
	@echo "Initializing Love2D web project..."
	@npm install

build-web: init-web build
	@echo "Building Love2D web project..."
	@love.js dist/game.love ./dist/web/ --title "My Awesome Game" --memory 64000000
	@cd dist/web && zip -r ../game-web.zip *