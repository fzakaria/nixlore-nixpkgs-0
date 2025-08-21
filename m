From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins: update on 2025-08-19
Date: Thu, 21 Aug 2025 04:17:41 +0000
Message-ID: <435156.c3208940631@nixpkgs.nixlore.dev>
In-Reply-To: <435156@nixpkgs.nixlore.dev>
References: <435156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435156#issuecomment-3208940631
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435156`
Commit: `5bf001f262ee6a0262c8486d18d6ac204ca1f7a8`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- yaziPlugins.lazygit
- yaziPlugins.mediainfo
- yaziPlugins.mount
- yaziPlugins.restore

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- yaziPlugins.lazygit
- yaziPlugins.mediainfo
- yaziPlugins.mount
- yaziPlugins.restore

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- yaziPlugins.mount

  :white_check_mark: 3 packages built:

- yaziPlugins.lazygit
- yaziPlugins.mediainfo
- yaziPlugins.restore

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- yaziPlugins.lazygit
- yaziPlugins.mediainfo
- yaziPlugins.mount
- yaziPlugins.restore

---

Error logs: `x86_64-darwin`

yaziPlugins.mount
<pre>Read from remote host khanelimac.local: No route to host
client_loop: send disconnect: Broken pipe</pre>
