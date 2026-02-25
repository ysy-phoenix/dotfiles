# Phoenix's dotfiles

This is a collection of my dotfiles and toolchains for my personal use.

> [!IMPORTANT]
> Principles: minimal, blazing-fast, customizable

## Tools

I would prioritize using the package manager for installation and then use the standalone installer as a secondary option.

Here is a record of the tools installed on my macOS, which will facilitate setup on a new computer.

<details>
<summary>Shell: <a href="https://fishshell.com/">fishshell</a> + <a href="https://starship.rs/">starship</a></summary>

```bash
brew install fish starship

# starship config
mkdir -p ~/.config && touch ~/.config/starship.toml
starship preset nerd-font-symbols -o ~/.config/starship.toml

# fisher config
curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher
fisher install jorgebucaran/nvm.fish
fisher install jorgebucaran/autopair.fish
fisher install jethrokuan/z

chsh -s "$(command -v fish)"
```
</details>

<details>
<summary> <a href="https://brew.sh/">brew</a> formulae and casks</summary>

```bash
❯ brew leaves | sort | column
azure-cli				            fish					libomp					proxychains-ng				solidity
bat					                fzf					    llvm					python@3.11				    starship
clang-format			            grip					lrzsz					python@3.12				    tesseract
cloc					            htop					mcfly					rbenv					    thefuck
cloudflared				            hugo					mono-libgdiplus			ripgrep					    tmux
cmake					            just					neovim					riscv/riscv/riscv-tools		tree
fd					                kubelogin				node@20					rsync					    typst
ffmpeg					            kubernetes-cli			open-mpi				shellcheck				    wget
filosottile/musl-cross/musl-cross	lazygit					pnpm					showkey					    x86_64-linux-gnu-binutils

❯ brew list --casks
alt-tab			font-maple-mono		font-maple-mono-nf	iguanatexmac		latexit-metadata	temurin
```
</details>

<details>
<summary> Other standalone tools</summary>

```bash
❯ ls ~/.local/bin
agent*        cursor*       cursor-agent@ env           env.fish      prek*         uv*           uvx*

❯ ls /usr/local/bin
azcopy*                        docker-index@                  gslj*                          mole*                          ps2pdf*                        trace_processor_shell
cagent@                        dvipdf*                        gslp*                          pdf2dsc*                       ps2pdf12*                      trae@
chromedriver*                  eps2eps*                       gsnd*                          pdf2ps*                        ps2pdf13*                      uninstall-wkhtmltox*
code@                          gs@                            hub-tool@                      pf2afm*                        ps2pdf14*                      unix-lpr.sh*
cursor@                        gs-noX11*                      kubectl@                       pfbtopfa*                      ps2pdfwr*                      wkhtmltoimage*
docker@                        gs-X11*                        kubectl.docker@                pphs*                          ps2ps*                         wkhtmltopdf*
docker-compose@                gsbj*                          lprsetup.sh*                   printafm*                      ps2ps2*
docker-credential-desktop@     gsdj*                          mdatp_traceviewer@             ps2ascii*                      rclone*
docker-credential-osxkeychain@ gsdj500*                       mo*                            ps2epsi*                       sage*
```
</details>

- Basic: [bat](https://github.com/sharkdp/bat), [thefuck](https://github.com/nvbn/thefuck)
- [Neovim](https://neovim.io/): [lazyvim](https://www.lazyvim.org/), [fd](https://github.com/sharkdp/fd), [fzf](https://github.com/junegunn/fzf), [ripgrep](https://github.com/BurntSushi/ripgrep), [lazygit](https://github.com/jesseduffield/lazygit)
- Infra: [azure-cli](https://github.com/Azure/azure-cli), [cloudflared](https://github.com/cloudflare/cloudflared), [kubernetes-cli](https://kubernetes.io/docs/reference/kubectl/), [kubelogin](https://github.com/Azure/kubelogin)
- Programming Languages
    - CPP: [clang](https://clang.llvm.org/), [clang-format](https://clang.llvm.org/docs/ClangFormat.html), [cmake](https://cmake.org/), [llvm](https://llvm.org/), [open-mpi](https://www.open-mpi.org/)
    - Python: [uv](https://docs.astral.sh/uv/), [ruff](https://docs.astral.sh/ruff/)
    - [Rust](https://rust-lang.org/): `~/.cargo/bin`
    - Ruby: [rbenv](https://rbenv.org/)
    - Latex: [latexit-metadata](https://www.chachatelier.fr/latexit/), [iguanatexmac](https://www.jonathanleroux.org/software/iguanatex/)
    - [Typst](https://typst.app/)
- DevOp: [better-commits](https://github.com/Everduin94/better-commits), [cloc](https://github.com/AlDanial/cloc), [docker](https://www.docker.com/),[just](https://just.systems/), [prek](https://github.com/j178/prek), [shellcheck](https://www.shellcheck.net/)
- Multimedia: [ffmpeg](https://ffmpeg.org/), [tesseract](https://github.com/tesseract-ocr/tesseract)
- Web: [bun](https://bun.com/), [hugo](https://htop.dev/), [node](https://nodejs.org/en), [nvm](https://github.com/nvm-sh/nvm)
- File: [rsync](https://github.com/RsyncProject/rsync), [azcopy](https://github.com/Azure/azure-storage-azcopy)
- System: [htop](https://htop.dev/), [tmux](https://github.com/tmux/tmux), [mole](https://github.com/tw93/Mole)
- Font: [Maple Mono](https://font.subf.dev/en/)

Update Scripts:

```bash
brew update && brew upgrade
uv self update && prek self update && mo update && bun upgrade && rustup update
```
