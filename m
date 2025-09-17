From: "Zerodya" <Zerodya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: floorp-bin (aarch64-linux)
Date: Wed, 17 Sep 2025 10:54:55 +0000
Message-ID: <443626.c3302440980@nixpkgs.nixlore.dev>
In-Reply-To: <443626@nixpkgs.nixlore.dev>
References: <443626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443626#issuecomment-3302440980
X-GitHub-Login: Zerodya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same hash mismatch here on x86
```
error: hash mismatch in fixed-output derivation '/nix/store/w66d6lf9jb5ngx92dszyjakawa9c9rkg-floorp-linux-amd64.tar.xz.drv':
         specified: sha256-hqXYalLzd4yj07eyUMPjaCCreSIy6N2M1EglhunB8vE=
            got:    sha256-JKLy05VpLcQgKLtMBq5aNY68xnqxKpaPo0DZM4utY0E=
```
