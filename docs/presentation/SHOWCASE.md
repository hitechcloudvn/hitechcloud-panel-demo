<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Panel demo"></p>

# HiTechCloud Panel demo: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Two ways to try HiTechCloud Panel: in the browser, or on a real server in Codespaces.

Download: [PowerPoint](hitechcloud-panel-demo-en.pptx) · [PDF](hitechcloud-panel-demo-en.pdf)

## Which one to choose

| Before | With this project |
| --- | --- |
| You want to see what the panel looks like | Open the browser demo and sign in with demo / demo |
| You want to test the real installation | Start a Codespace, it takes 15 to 30 minutes |
| You want to run customer sites | Use neither. Install on your own server |

## What you can look at

<img src="images/features-en.png" alt="User panel; HiTechAdmin; English and Vietnamese; Reset demo">

## Screenshots

**User panel, dashboard with simulated data**

<img src="../../docs/presentation/images/shot-user-dashboard.png" alt="User panel, dashboard with simulated data">

**User panel, domains**

<img src="../../docs/presentation/images/shot-user-domains.png" alt="User panel, domains">

**User panel, application installer**

<img src="../../docs/presentation/images/shot-user-auto-installer.png" alt="User panel, application installer">

**HiTechAdmin, WebEngine configuration**

<img src="../../docs/presentation/images/shot-admin-webservers.png" alt="HiTechAdmin, WebEngine configuration">

**HiTechAdmin, hosting plans**

<img src="../../docs/presentation/images/shot-admin-plans.png" alt="HiTechAdmin, hosting plans">

## How the browser demo answers

<img src="images/flow-en.png" alt="Page loads → Request → Answer → Changes">

## Files

| Part | What it does |
| --- | --- |
| site/user | Static build of the user panel |
| site/admin | Static build of HiTechAdmin |
| site/demo-assets | The script that answers requests with simulated data |
| .devcontainer | Codespaces setup: machine, scripts and ports |

## Try it

1. Open demo.panel.hitechcloud.vn
2. Choose the user panel or the admin panel
3. Sign in with demo / demo and click around

```bash
# in the browser: https://demo.panel.hitechcloud.vn
# sign in with demo / demo

# or serve the static demo on your own computer
git clone https://github.com/hitechcloudvn/\
hitechcloud-panel-demo.git
cd hitechcloud-panel-demo/site
python3 -m http.server 8080
```

## Good to know

- **Simulated answers.** Numbers and lists are examples. Some admin pages show empty or odd values
- **Codespaces has a cost.** Usage counts against your own GitHub account. Stop or delete the Codespace afterwards
- **Not a server setup.** Do not copy the Codespaces configuration to a real server

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-panel-demo-en.pdf)
