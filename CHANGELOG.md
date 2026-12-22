## 2026.12.20
### Added
- Horizontal swing modes in HVAC

## 2026.12.22
### Added
- Direct go2rtc camera support:
------------
1. Create a Home Assistant Text helper:
   Settings -> Devices & services -> Helpers -> Create helper -> Text
	Name: go2rtc URL
	Icon: mdi:video-wireless
	Maximum length: 255
	[Create]
	=> After creating, input value: https://your-go2rtc-host:1985

2. In the HA-Fusion camera item's settings, choose Camera source = go2rtc
   and enter the stream name exactly as configured in go2rtc (for example: driveway).
------------
URL behavior
------------
The player reads input_text.go2rtc_url dynamically. If the helper is missing or empty, the go2rtc camera displays a
setup message. Each camera stores only its stream_name, not a server URL.
Changing the helper updates the server URL centrally for all go2rtc cameras.
