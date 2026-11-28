From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 2.32.1 -> 2.33.1
Date: Sat, 28 Nov 2026 14:29:42 +0000
Message-ID: <594583.c7240711797@nixpkgs.nixlore.dev>
In-Reply-To: <594583@nixpkgs.nixlore.dev>
References: <594583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594583#issuecomment-7240711797
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build does succeed locally, probably something weird with the electron sandbox in the actions runner (it's failing at the version check hook).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594583`
Commit: `b79b367e9c4da647bd6c36020a997cef3ca64500`

---
### `x86_64-linux`

  ✅ 1 package built:

- teams-for-linux
