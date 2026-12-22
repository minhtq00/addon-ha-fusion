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
   => After creating, input value for this helper: https://your-go2rtc-host:1985

3. In the HA-Fusion camera item's settings, choose Camera source = go2rtc
   and enter the stream name exactly as configured in go2rtc (for example: driveway).

4. Add the config below to go2rtc addon:
webrtc:

  listen: ":8555"
  
    candidates:
    
        - your-go2rtc-host:8555
        
        - stun:8555

6. Create Port Forwarding rule on your Internet router:

External port	8555

Internal IP	IP of your-go2rtc-host

Internal port	8555

Protocol	TCP and UDP

------------
