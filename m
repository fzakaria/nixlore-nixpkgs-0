From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Vendored copies of libz in Rust crates
Date: Tue, 06 Oct 2026 17:23:27 +0000
Message-ID: <570946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570946
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**The checklists in this issue are *not* actively being maintained. Updating them is fine, but these fixes are primarily being tracked as build failures. It is okay if your PR is not linked to a given checkbox.**

Tracking issue for pre-active fixing of packages affected by https://github.com/NixOS/nixpkgs/pull/537108

This list might contain false-positives, because cargo-auditable is not 100% accurate at recording dependencies.

# Packages

* [ ] `aiken`
* [ ] `amber-lang`
* [ ] `amp`
* [ ] `asfa`
* [ ] `ashell`
* [ ] `autokuma`
* [ ] `av1an-unwrapped`
* [ ] `bleur`
* [ ] `blightmud`
* [ ] `blightmud-tts`
* [ ] `blockstream-electrs`
* [ ] `bootc`
* [ ] `bounty`
* [ ] `buckle`
* [ ] `cargo-bisect-rustc`
* [ ] `cargo-bitbake`
* [ ] `cargo-c`
* [ ] `cargo-cache`
* [ ] `cargo-crev`
* [ ] `cargo-geiger`
* [ ] `cargo-leptos`
* [ ] `cargo-outdated`
* [ ] `cargo-plumbing`
* [ ] `cargo-preflight`
* [ ] `cargo-public-api`
* [ ] `cargo-release`
* [ ] `cargo-tarpaulin`
* [ ] `cargo-udeps`
* [ ] `cargo-ui`
* [ ] `cargo-unused-features`
* [ ] `cargo-vet`
* [ ] `clipcat`
* [ ] `cloud-hypervisor`
* [ ] `cocogitto`
* [ ] `code2prompt`
* [ ] `codeberg-cli`
* [ ] `commit-notifier`
* [ ] `committed`
* [ ] `convco`
* [ ] `couchbase-shell`
* [ ] `crabz`
* [ ] `crates-tui`
* [ ] `delta`
* [ ] `deno`
* [ ] `dioxionary`
* [ ] `dioxus-cli`
* [ ] `electrs`
* [ ] `elmPackages.elm-json`
* [ ] `emissary`
* [ ] `ethersync`
* [ ] `fff-mcp`
* [ ] `finalfrontier`
* [ ] `framework-tool`
* [ ] `framework-tool-tui`
* [ ] `fselect`
* [ ] `gephgui-wry`
* [ ] `gex`
* [ ] `gfold`
* [ ] `git-absorb`
* [ ] `git-branchless`
* [ ] `git-chain`
* [ ] `git-cliff`
* [ ] `git-graph`
* [ ] `git-instafix`
* [ ] `git-interactive-rebase-tool`
* [ ] `git-metrics`
* [ ] `git-ps-rs`
* [ ] `git-quickfix`
* [ ] `git-stack`
* [ ] `git-statuses`
* [ ] `git-together`
* [ ] `git-workspace`
* [ ] `gitlogue`
* [ ] `gitoxide`
* [ ] `gitpulsar`
* [ ] `gitrs`
* [ ] `gitui`
* [ ] `goldboot`
* [ ] `h5v`
* [ ] `hayabusa-sec`
* [ ] `hck`
* [ ] `heatseeker`
* [ ] `himalaya`
* [ ] `hk`
* [ ] `http-nu`
* [ ] `hurl`
* [ ] `iay`
* [ ] `idescriptor`
* [ ] `ironbar`
* [ ] `ivyterm`
* [ ] `josh`
* [ ] `joshuto`
* [ ] `journaldriver`
* [ ] `kafka-delta-ingest`
* [ ] `kftray`
* [ ] `klipper-estimator`
* [ ] `knope`
* [ ] `koji`
* [ ] `komac`
* [ ] `krankerl`
* [ ] `lan-mouse`
* [ ] `lapce`
* [ ] `leftwm-theme`
* [ ] `leo-lang`
* [ ] `libsignal-ffi`
* [ ] `lighthouse`
* [ ] `lsd`
* [ ] `lstr`
* [ ] `lua51Packages.lux-lua`
* [ ] `lua52Packages.lux-lua`
* [ ] `lua53Packages.lux-lua`
* [ ] `lua54Packages.lux-lua`
* [ ] `lua55Packages.lux-lua`
* [ ] `luaPackages.lux-lua`
* [ ] `luajitPackages.lux-lua`
* [ ] `lux-cli`
* [ ] `maa-cli`
* [ ] `matrix-conduit`
* [ ] `matrix-continuwuity`
* [ ] `matrix-tuwunel`
* [ ] `mdbook-plugins`
* [ ] `meli`
* [ ] `nbted`
* [ ] `nodtool`
* [ ] `nushell`
* [ ] `nushellPlugins.gstat`
* [ ] `nushellPlugins.query`
* [ ] `oci2git`
* [ ] `openapi-tui`
* [ ] `packetry`
* [ ] `packsquash`
* [ ] `parseable`
* [ ] `passless`
* [ ] `pesde`
* [ ] `pijul`
* [ ] `pineflash`
* [ ] `pls`
* [ ] `polkadot`
* [ ] `pr-tracker`
* [ ] `prefetch-npm-deps`
* [ ] `prisma-engines`
* [ ] `prisma-engines_6`
* [ ] `prisma-engines_7`
* [ ] `prr`
* [ ] `pullomatic`
* [ ] `radicle-artifact`
* [ ] `radicle-httpd`
* [ ] `rainfrog`
* [ ] `refinery-cli`
* [ ] `reindeer`
* [ ] `release-plz`
* [ ] `reth`
* [ ] `rink`
* [ ] `ripasso-cursive`
* [ ] `rover`
* [ ] `rq`
* [ ] `rsonpath`
* [ ] `rucola`
* [ ] `ruffle`
* [ ] `rustus`
* [ ] `rye`
* [ ] `sail`
* [ ] `schemamap`
* [ ] `selfci`
* [ ] `sentry-cli`
* [ ] `sequoia-git`
* [ ] `sheldon`
* [x] `smeagol` #571265
* [ ] `snowemu`
* [ ] `solana-agave`
* [ ] `solana-cli`
* [ ] `sonic-server`
* [ ] `spr`
* [ ] `stalwart`
* [ ] `stalwart-mail`
* [ ] `stalwart_0_15`
* [ ] `stalwart_0_16`
* [ ] `starship-jj`
* [ ] `static-web-server`
* [ ] `stax`
* [ ] `steel-language-server`
* [ ] `stgit`
* [ ] `teamtype`
* [ ] `tectonic-unwrapped`
* [ ] `tenere`
* [ ] `terminal-typeracer`
* [ ] `tiny-wii-backup-manager`
* [ ] `tuicr`
* [ ] `unftp`
* [ ] `utpm`
* [ ] `vector`
* [ ] `wallust`
* [ ] `wally`
* [ ] `warpgate`
* [ ] `weave`
* [ ] `windmill`
* [ ] `workset`
* [ ] `wyvern`
* [ ] `yek`
* [ ] `zed-discord-presence`
* [ ] `zee`
* [ ] `zellij-unwrapped`
* [ ] `zenoh-backend-filesystem`
* [ ] `zenoh-backend-rocksdb`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570946
