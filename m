From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools: 80.10.1 -> 82.0.1
Date: Thu, 23 Apr 2026 20:43:18 +0000
Message-ID: <512903.c4307903055@nixpkgs.nixlore.dev>
In-Reply-To: <512903@nixpkgs.nixlore.dev>
References: <512903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512903#issuecomment-4307903055
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ERROR Missing dependencies:
        setuptools<81,>=78.1.1
building '/nix/store/x6h0jvz94kma3s8i8nb4330dgjxsclj0-python3.13-html5lib-1.1-unstable-2024-02-21.drv'...
error: Cannot build '/nix/store/0xwx7gbny9if54kxvx8cfd7jq1p9y7bl-python3.13-zope-event-6.1.drv'.
```
https://github.com/zopefoundation/zope.event/blob/25ceeef92d04b566979668928b57bc2559e0fd17/pyproject.toml#L5
