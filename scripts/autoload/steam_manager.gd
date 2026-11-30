extends Node
## Starts Steam through GodotSteam and wraps the Steam features Bite Sized uses:
## achievements, Rich Presence and the overlay. Steam Cloud needs no code (Steam Auto-Cloud
## syncs the user:// save folder).
##
## If Steam isn't running (e.g. playing from the editor with Steam closed), the game keeps
## running and every call here quietly does nothing. Check `is_available` where it matters.

## Emitted when the Steam overlay (Shift+Tab, or the Steam button on the Deck) opens or closes.
## The game should pause while it's open.
signal overlay_toggled(active: bool)

## Valve's public test app ("Spacewar"). Used until Bite Sized has its own app ID.
const TEST_APP_ID: int = 480
## TODO: replace with Bite Sized's app ID from Steamworks once the app is created.
const APP_ID: int = TEST_APP_ID

var is_available: bool = false
var is_on_steam_deck: bool = false
var player_name: String = ""


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	# Steam sets this variable when the game runs on a Steam Deck.
	is_on_steam_deck = OS.get_environment("SteamDeck") == "1"

	# A release build started outside Steam relaunches itself through Steam.
	# Skipped for debug builds and the test app ID.
	if not OS.is_debug_build() and APP_ID != TEST_APP_ID and Steam.restartAppIfNecessary(APP_ID):
		get_tree().quit()
		return

	# embed_callbacks = true: GodotSteam runs Steam callbacks itself every frame.
	var result: Dictionary = Steam.steamInitEx(APP_ID, true)
	var status: int = result.get("status", -1)
	if status != Steam.STEAM_API_INIT_RESULT_OK:
		print("Steam not available (%s). Steam features are off." % str(result.get("verbal", status)))
		return

	is_available = true
	player_name = Steam.getPersonaName()
	Steam.overlay_toggled.connect(_on_steam_overlay_toggled)
	print("Steam ready: app %d, Steam Deck: %s" % [Steam.getAppID(), is_on_steam_deck])


func _exit_tree() -> void:
	if is_available:
		Steam.steamShutdown()


## Unlocks an achievement by its API name (as set in Steamworks) and saves it to Steam.
## Safe to call more than once.
func unlock_achievement(api_name: String) -> void:
	if not is_available:
		return
	if Steam.setAchievement(api_name):
		Steam.storeStats()
	else:
		push_warning("Steam: unknown achievement '%s'" % api_name)


## Sets a Rich Presence key. The text friends see comes from the "steam_display" key, whose
## value is a token (e.g. "#InMenu") defined in the Rich Presence file uploaded to Steamworks.
func set_rich_presence(key: String, value: String) -> void:
	if is_available:
		Steam.setRichPresence(key, value)


func clear_rich_presence() -> void:
	if is_available:
		Steam.clearRichPresence()


func _on_steam_overlay_toggled(active: bool, _user_initiated: bool, _app_id: int) -> void:
	overlay_toggled.emit(active)
