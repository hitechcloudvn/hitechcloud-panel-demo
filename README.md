<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud Panel demo: Two ways to try HiTechCloud Panel: in the browser, or on a real server in Codespaces"></p>

# HiTechCloud Panel demo

**English** · [Tiếng Việt](README.vi.md)

The browser demo opens the user panel and HiTechAdmin with simulated data. No server is behind it, and your changes stay in your browser. To see the real installation, open this repository in GitHub Codespaces: it installs the panel from the signed public release. The panel's source code is not in this repository.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-panel-demo-en.pptx), [PDF](docs/presentation/hitechcloud-panel-demo-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="What you can look at: User panel; HiTechAdmin; English and Vietnamese; Reset demo"></p>

<p align="center">
<img src="docs/presentation/images/shot-user-dashboard.png" width="32%" alt="User panel, dashboard with simulated data">
<img src="docs/presentation/images/shot-user-domains.png" width="32%" alt="User panel, domains">
<img src="docs/presentation/images/shot-user-auto-installer.png" width="32%" alt="User panel, application installer">
<img src="docs/presentation/images/shot-admin-webservers.png" width="32%" alt="HiTechAdmin, WebEngine configuration">
<img src="docs/presentation/images/shot-admin-plans.png" width="32%" alt="HiTechAdmin, hosting plans">
</p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Page loads → Request → Answer → Changes"></p>

## Browser demo

| Panel | Address | Sign in |
| --- | --- | --- |
| User panel | <https://demo.panel.hitechcloud.vn/user/en/> | `demo` / `demo` |
| HiTechAdmin | <https://demo.panel.hitechcloud.vn/admin/en/> | `demo` / `demo` |

The builds in `site/user`, `site/admin` and `site/demo-assets` are minified and updated automatically. Do not edit them by hand.

## Real server in GitHub Codespaces

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/hitechcloudvn/hitechcloud-panel-demo?quickstart=1)

You need a Codespace with at least 4 cores, 8 GB of RAM and 32 GB of disk. It starts an Ubuntu 24.04 system with systemd, downloads the newest `panel-v*` release from [hitechcloud-panel-releases](https://github.com/hitechcloudvn/hitechcloud-panel-releases), checks its signature and checksums and installs it. At the end the terminal prints both addresses (ports 2083 and 2087, see the PORTS tab) and the sign-in.

| Task | Command |
| --- | --- |
| Follow the installation | `tail -f /var/tmp/hc-demo/setup.log` |
| Run it again | `bash .devcontainer/scripts/setup.sh` |

Usage is billed to the Codespaces quota of **your own GitHub account**, not to HiTechCloud. The sign-in is meant for your Codespace only. For a real installation see the [documentation](https://panel.hitechcloud.vn/docs/).

## License

The builds are under the [HiTechCloud Panel Binary License](LICENSE).

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md)
