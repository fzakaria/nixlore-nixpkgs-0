From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] nixos/facter: fix collectDrivers returning nested lists
Date: Thu, 18 Dec 2025 10:52:17 +0000
Message-ID: <471707.c3669675363@nixpkgs.nixlore.dev>
In-Reply-To: <471707@nixpkgs.nixlore.dev>
References: <471707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471707#issuecomment-3669675363
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build --eval-system x86_64-linux -A nixos-facter.tests
Finished at 11:51:35 after 4s
/nix/store/yyhn7z0bamdms24iij5li9bzd69r7y50-vm-test-run-facter
```
