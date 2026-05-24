From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: init at 1.0.0-alpha.94
Date: Sun, 24 May 2026 22:15:00 +0000
Message-ID: <516598.rc3295398632@nixpkgs.nixlore.dev>
In-Reply-To: <516598.patch.a24759cc0a7f@nixpkgs.nixlore.dev>
References: <516598@nixpkgs.nixlore.dev> <516598.patch.a24759cc0a7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516598#discussion_r3295398632
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix

```
error: hash mismatch in fixed-output derivation '/nix/store/vpw6z88c2aaawipz8h7v9pl5zc1nbj10-rustfs-1.0.0-beta.3-vendor-staging.drv':
         specified: sha256-RuQb3k/0wm8ginhw/09ZDz22JdoYtDSwsOo07p4n03M=
            got:    sha256-i6Hwr6y59CjNCm6ogO6VjVgcCtm5DrKaRMjh2h3T8zY=
```

it would be good to know what changed
