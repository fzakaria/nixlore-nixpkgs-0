From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logseq: slow to start
Date: Sat, 16 May 2026 22:09:05 +0000
Message-ID: <520647.c4468363202@nixpkgs.nixlore.dev>
In-Reply-To: <520647@nixpkgs.nixlore.dev>
References: <520647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520647#issuecomment-4468363202
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far that looks a lot better. Thanks!

Tested with:

```
nix shell 'github:nixos/nixpkgs/release-25.11#logseq' --command fish
logseq
```
