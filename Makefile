
run:
	dotnet run --project PgVector.Articles --launch-profile http

get:
	curl http://localhost:5072/weatherforecast | jq
