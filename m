From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-mcp-server: 0.25.0 -> 0.27.0
Date: Sun, 28 Dec 2025 09:41:28 +0000
Message-ID: <474097.c3694608973@nixpkgs.nixlore.dev>
In-Reply-To: <474097@nixpkgs.nixlore.dev>
References: <474097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474097#issuecomment-3694608973
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474097`
Commit: `2c535bca6362084d925d869ba799aa2cfe0e16ec`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- github-mcp-server

---
### `aarch64-linux`

  :x: 1 package failed to build:

- github-mcp-server

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- github-mcp-server

---

Error logs: `aarch64-linux`

github-mcp-server
<pre>Read from remote host aarch64-build-box.nix-community.org: Connection timed out
client_loop: send disconnect: Broken pipe</pre>
