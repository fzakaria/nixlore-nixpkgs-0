From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foldersync-desktop: init at 2.8.5
Date: Wed, 14 Jan 2026 23:56:45 +0000
Message-ID: <475273.c3752240298@nixpkgs.nixlore.dev>
In-Reply-To: <475273@nixpkgs.nixlore.dev>
References: <475273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475273#issuecomment-3752240298
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475273`
Commit: `cd87f12fb4022e8df6e4a63e22c0cb5192aeebb4`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- foldersync-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- foldersync-desktop

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- foldersync-desktop

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- foldersync-desktop

---

Error logs: `x86_64-darwin`

foldersync-desktop
<pre>copying path &#x27;/nix/store/wwj8vi1cfvj9qcchl38y5hnb6jvr9zar-lzfse-1.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/lmzggsi8627kpqdg7br88dvsb9bjc7bm-undmg-1.1.0-unstable-2024-08-02&#x27; from &#x27;https://cache.nixos.org&#x27;...
Running phase: unpackPhase
unpacking source archive /nix/store/6prbrsvlvjv0qgm3dvg0yy8nrw44s97l-foldersync-desktop-2.8.3-mac-amd64.zip
do not know how to unpack source archive /nix/store/6prbrsvlvjv0qgm3dvg0yy8nrw44s97l-foldersync-desktop-2.8.3-mac-amd64.zip</pre>

---

Error logs: `aarch64-darwin`

foldersync-desktop
<pre>copying path &#x27;/nix/store/qdgq61930jrxiabagi1dmad9yx1v773v-lzfse-1.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/x4c3h8lzd0n480g7bi9dc0d52kb2hvzd-undmg-1.1.0-unstable-2024-08-02&#x27; from &#x27;https://cache.nixos.org&#x27;...
Running phase: unpackPhase
unpacking source archive /nix/store/n0kc58dlxrb7bxg4gyqcaczch0p4rkad-foldersync-desktop-2.8.3-mac-aarch64.zip
do not know how to unpack source archive /nix/store/n0kc58dlxrb7bxg4gyqcaczch0p4rkad-foldersync-desktop-2.8.3-mac-aarch64.zip</pre>
