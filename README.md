# turbinobash-web-lx

Turbinobash **lx** module — LXC containers with turbinobash `/apps` layout inside, host symlinks under `/lxcs`.

Separate sub-repo: install into [turbinobash-web](https://github.com/xavdp-pro/turbinobash-web) as `modules/lx` (symlink or submodule).

## Layout

```
Inside LXC container:
  /apps/<app>/app/webroot/
  /apps/<app>/{etc,log,tmp,sav,nosav}/

On host:
  /lxcs/<container>/<app>  →  .../rootfs/apps/<app>/app

Registry:
  /conf/lx-layouts.conf     container|app_name|description
```

## Install

```bash
git clone https://github.com/xavdp-pro/turbinobash-web-lx.git /var/lib/turbinobash-web-lx
cd /var/lib/turbinobash-web-lx
sudo ./install.sh
# re-login shell for tb completion
```

Requires **turbinobash-web** already installed (`/var/lib/turbinobash-web`, `/bin/tb`).

## Usage

```bash
tb lx list                          # LXC containers
tb lx links                         # /lxcs symlinks

tb lx sudo/create myct myapp        # container + /apps layout + /lxcs link
tb lx sudo/create myct myapp --nocontainer   # layout only (container exists)

tb lx sudo/register myct myapp    # add to registry + sync link
tb lx sudo/init myct myapp        # mkdir /apps/myapp/... in rootfs
tb lx sudo/sync                   # refresh all links
tb lx sudo/sync myct              # one container

tb lx sudo/container/create myct  # LXD API create (debian13)
tb lx sudo/container/start myct
tb lx sudo/links/list
```

## Submodule (optional)

From turbinobash-web repo:

```bash
git submodule add https://github.com/xavdp-pro/turbinobash-web-lx.git modules/lx-subrepo
ln -sfn ../lx-subrepo/lx modules/lx
```

Or keep a symlink via `install.sh` (default on this server).

## Related

- Host LXC runbook: `/root/scripts/LXC-CLOUDFLARE.md`
- Cloudflare tunnel deploy: `/root/scripts/deploy-lxc-app.sh`

## Work with Xavier de Poorter

I design and build infrastructure, custom applications and SaaS products. If you’re starting a project or need help with an existing system, email me directly at [xavier@xavdp.pro](mailto:xavier@xavdp.pro). A few lines about what you want to build or improve are enough. [Explore my work](https://xavdp.pro/).

---

## Support

If you find this project useful and would like to support its development, you can buy me a coffee:

[![Buy Me A Coffee](https://img.shields.io/badge/Buy%20Me%20A%20Coffee-support-FFDD00?style=for-the-badge&logo=buy-me-a-coffee&logoColor=black)](https://buymeacoffee.com/xavdp)
