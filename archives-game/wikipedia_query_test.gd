extends Label

@onready var http: HTTPRequest = $HTTPRequest
@export var wikipedia_title: String
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	http.request_completed.connect(_on_request_completed)
	fetch_wiki_summary(wikipedia_title)

func fetch_wiki_summary(page_title: String) -> void:
	var base_url := "https://en.wikipedia.org/w/api.php"
	var params := "?action=query&prop=extracts&exintro=1&explaintext=1&format=json&titles=" + page_title.uri_encode()
	
	# MediaWiki requires a descriptive User-Agent header to avoid 403 blocks
	var headers := ["User-Agent: MyGodotApp/1.0 (contact@example.com)"]
	
	var error := http.request(base_url + params, headers)
	if error != OK:
		push_error("error")

	
func _on_request_completed(result: int, response_code: int, _headers: PackedStringArray, body: PackedByteArray) -> void:
	if result != HTTPRequest.RESULT_SUCCESS or response_code != 200:
		push_error("HTTP Error: %s" % response_code)
		return
	
	var json_text := body.get_string_from_utf8()
	var data = JSON.parse_string(json_text)

	if data is Dictionary and data.has("query"):
		var pages: Dictionary = data["query"]["pages"]
		for page_id in pages:
			text = pages[page_id].get("extract", "No extract found.")
