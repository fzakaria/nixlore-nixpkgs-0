From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: unknown option `--no-link'
Date: Wed, 25 Feb 2026 18:00:18 +0000
Message-ID: <494065.c3961013234@nixpkgs.nixlore.dev>
In-Reply-To: <494065@nixpkgs.nixlore.dev>
References: <494065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494065#issuecomment-3961013234
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nixos-rebuild build --no-build-output
$ ls -lah ./result
ls: cannot access './result': No such file or directory
```
