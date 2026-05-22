From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordbook: 0.4.0 -> 1.0.0
Date: Fri, 22 May 2026 05:50:24 +0000
Message-ID: <522617.c4515501265@nixpkgs.nixlore.dev>
In-Reply-To: <522617@nixpkgs.nixlore.dev>
References: <522617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522617#issuecomment-4515501265
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ ./result/bin/wordbook
Traceback (most recent call last):
  File "/nix/store/7hpib6gyrczz5mhppkalxkpsnd45vgsw-wordbook-1.0.0/bin/.wordbook-wrapped", line 38, in <module>
    from gi.repository import Gio
ModuleNotFoundError: No module named 'gi'
```
I don't think it will work.
