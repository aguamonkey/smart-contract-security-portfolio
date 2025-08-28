test:
	forge test -vvv

lint:
	npx solhint '**/*.sol'

fmt:
	npx prettier --write '**/*.{sol,md}'

slither:
	slither . --solc-remaps "forge-std/=lib/forge-std/src/" --print human-summary || true
