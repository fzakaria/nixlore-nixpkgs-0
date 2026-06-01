From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: correct timeout logic
Date: Mon, 01 Jun 2026 03:40:44 +0000
Message-ID: <523423.c4589339709@nixpkgs.nixlore.dev>
In-Reply-To: <523423@nixpkgs.nixlore.dev>
References: <523423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523423#issuecomment-4589339709
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea why `limine` failed, but should be unrelated as it seems have cache.

```
these 2 paths will be fetched (272.6 KiB download, 705.3 KiB unpacked):
  /nix/store/z8yjg4dgzjhm70ixivp83hncg7bpvy3j-limine-12.3.1
  /nix/store/2gxhjsv8rdds9gxqhmnwds9qk4fnvq9k-limine-12.3.1-dev
copying path '/nix/store/z8yjg4dgzjhm70ixivp83hncg7bpvy3j-limine-12.3.1' from 'https://cache.nixos.org'
copying path '/nix/store/2gxhjsv8rdds9gxqhmnwds9qk4fnvq9k-limine-12.3.1-dev' from 'https://cache.nixos.org'
```
