From: "frontsideair" <frontsideair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo-unwrapped: 2.9.6 -> 2.9.14
Date: Sun, 10 May 2026 16:39:01 +0000
Message-ID: <518655.c4415795514@nixpkgs.nixlore.dev>
In-Reply-To: <518655@nixpkgs.nixlore.dev>
References: <518655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518655#issuecomment-4415795514
X-GitHub-Login: frontsideair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build & run `--version` using your branch successfully on `aarch64-darwin`. Thanks for updating!!

```
> nix build github:arehtyH/nixpkgs/update/turbo-unwrapped#turbo

> ./result/bin/turbo --version
2.9.12
```
