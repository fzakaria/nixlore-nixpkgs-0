From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_movim:_0.35.4_=E2=86=92_0.35.5?=
Date: Sat, 07 Nov 2026 09:17:34 +0000
Message-ID: <583465.c6704960904@nixpkgs.nixlore.dev>
In-Reply-To: <583465@nixpkgs.nixlore.dev>
References: <583465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583465#issuecomment-6704960904
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build --no-out-link -A movim -A nixosTests.movim
/nix/store/45i8kzlr4p135i83z30gngl7p3q3ddfr-movim-0.35.5
/nix/store/vjkqgrpgwj6lq38p9mm034gbb3hpc0gf-vm-test-run-movim-ejabberd-h2o
/nix/store/lyvkn75nilhag0ddi88xdza67by41dqw-vm-test-run-movim-prosody-nginx
```
