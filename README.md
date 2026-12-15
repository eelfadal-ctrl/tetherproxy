# TetherProxy

A tiny, single-file Windows app that turns the system proxy on and off in one click.

Built for the case where your internet reaches the PC through something else — a phone on USB or Wi-Fi tethering, a router running a proxy on port 8080, or a local proxy client — and you keep having to dig through Windows settings to point the machine at it and then dig back to undo it.

![TetherProxy](docs/screenshot.png)

## What it does

- Reads the real state from the registry and shows it plainly: on or off, and the exact address in use.
- One button toggles it.
- **Router gateway** mode finds the default gateway by itself and uses `<gateway>:<port>`. This is the tethering case: the phone becomes the gateway, so the address is found for you.
- **Custom server** mode takes any `host:port` you type.
- **Bypass list** writes `ProxyOverride` (default `<local>`, semicolon separated).
- **Test connection** checks that traffic actually gets through before you rely on it.
- **Copy address** puts the current proxy address on the clipboard.
- Remembers your settings in `%APPDATA%\TetherProxy\settings.ini`.

## How to set it up (phone → PC)

The PC needs an address and a port. The address is the phone's IP on the shared connection, and when you tether, that phone **is** the PC's default gateway — which is why TetherProxy can find it on its own. What you have to arrange on the phone is the proxy server itself. There are two ways.

### Option A — your VPN or proxy app already shares to the LAN

Most proxy clients have a switch for this. Turn it on, note the port, and connect the phone to the PC (USB tethering or hotspot).

<p>
<img src="docs/vpn-allow-lan.jpg" width="260" alt="Proxy client with Allow LAN enabled on port 8080">
</p>

Then open TetherProxy, leave **Source** on *Router gateway*, set **Port** to that port (8080 in the example), and press **Turn proxy on**. The window fills in the address it used, so you can see exactly what the PC is pointed at.

### Option B — your app cannot share, so use Every Proxy

Install [Every Proxy](https://play.google.com/store/apps/details?id=com.gorillasoftware.everyproxy) on the phone, open the **Server** tab and switch on **HTTP Proxy**.

<p>
<img src="docs/every-proxy-port-conflict.jpg" width="260" alt="Every Proxy server tab showing that port 8080 is not available">
</p>

**If it says "Port 8080 is not available",** something else on the phone already owns that port — usually the VPN app itself, which is the good case: it means the VPN can share directly, so use Option A instead. If you really do need Every Proxy, give it another port in its own settings, then put that same port in TetherProxy.

### Then

Press **Test connection** before you rely on it. If the test fails, the phone is not serving the proxy on that address and port yet — check that the toggle on the phone is really on and that the phone and PC are on the same shared connection.

## How it works

1. **Read the state.** It reads `ProxyEnable` and `ProxyServer` from `HKCU\...\Internet Settings` every time it paints, so the window never shows a stale state, even if the proxy was changed somewhere else.
2. **Find the address.** In *Router gateway* mode it enumerates the adapters (`GetAdaptersInfo`) and takes the first real IPv4 default gateway. With USB or Wi-Fi tethering that gateway is the phone. In *Custom server* mode it uses whatever you typed.
3. **Write it.** `ProxyEnable = 1` and `ProxyServer = "<host>:<port>"`, plus `ProxyOverride` for the bypass list.
4. **Tell Windows.** `InternetSetOption(INTERNET_OPTION_SETTINGS_CHANGED)` and `INTERNET_OPTION_REFRESH`, so already-running apps pick the change up without a sign-out.
5. **Off** reverses it: `ProxyEnable = 0`, `ProxyServer` removed, same refresh.

There is no background service, no driver and no network interception: it flips the same switch you would flip by hand in Settings, Network, Proxy.

## What it touches

Only three values, all under `HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings`:

| Value | Written |
| --- | --- |
| `ProxyEnable` | `1` on, `0` off |
| `ProxyServer` | `<host>:<port>` on, removed off |
| `ProxyOverride` | your bypass list, removed when empty |

Nothing else. No services, no drivers, no elevation, no admin prompt, no scheduled tasks, no network calls of its own except the optional connection test.

## Requirements

Windows 10 or 11. No runtime, no installer, no .NET, no PowerShell. Two builds: `x64` and `x86`.

## Install

Download `TetherProxy-x64.exe` (or `-x86`) from [Releases](../../releases) and run it. That's the whole install.

The binaries are not code-signed yet, so Windows SmartScreen will show a "Windows protected your PC" prompt on first run: **More info → Run anyway**. If Windows marks the file as coming from another computer, right-click → Properties → Unblock.

## Support

Questions, bug reports and ideas: [contact the developer on Telegram](https://t.me/fatmi24).

The same link is inside the program: the **Contact the developer** button at the bottom of the window opens the chat, and **About** shows the version and license.

## Build from source

Any mingw-w64 cross compiler works. On Linux:

```sh
sudo apt install gcc-mingw-w64-x86-64 binutils-mingw-w64-x86-64
x86_64-w64-mingw32-windres res.rc -O coff -o res.o
x86_64-w64-mingw32-gcc -O2 -s -municode -mwindows tetherproxy.c res.o \
  -o TetherProxy.exe -lwininet -liphlpapi -ladvapi32 -lcomctl32 -lgdi32 -luser32 -lshell32
```

Or use `./build.sh`, which builds both architectures if both toolchains are present. The GitHub Actions workflow builds both on every tag.

## Notes and limits

- Firefox and Telegram keep their own proxy settings and ignore this.
- A wrong proxy address will cut your internet until you press the button again. That is what the button is for.
- It only changes settings for the current user, so it never needs admin rights and cannot break another account.

## Contributing

Bug reports and pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md). Version history is in [CHANGELOG.md](CHANGELOG.md).

## License

MIT. See [LICENSE](LICENSE).
