From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wafw00f
Date: Wed, 08 Oct 2025 08:20:31 +0000
Message-ID: <449737.c3380298352@nixpkgs.nixlore.dev>
In-Reply-To: <449737@nixpkgs.nixlore.dev>
References: <449737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449737#issuecomment-3380298352
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is with `pluginbase`.

```bash
error: Cannot build '/nix/store/5plg1hd4qvsbgxjccn853z2m1rir6saa-python3.13-pluginbase-1.0.1.drv'.
...
```
