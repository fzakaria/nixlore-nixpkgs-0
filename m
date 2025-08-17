From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: Cannot build with nom
Date: Sun, 17 Aug 2025 17:34:44 +0000
Message-ID: <433995.c3194540864@nixpkgs.nixlore.dev>
In-Reply-To: <433995@nixpkgs.nixlore.dev>
References: <433995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433995#issuecomment-3194540864
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And you don't see this error without `nom`? This seems to be from `nixos-rebuild` itself:

```text
error: getting status of '/home/sigmanificient/dotfiles': No such file or directory
```
