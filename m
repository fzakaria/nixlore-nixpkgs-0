From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_rustical:_0.12.15_=E2=86=92_0.12.17;_add_nix-up?= =?utf-8?q?date-script?=
Date: Wed, 03 Jun 2026 18:18:13 +0000
Message-ID: <527622.c4615455845@nixpkgs.nixlore.dev>
In-Reply-To: <527622@nixpkgs.nixlore.dev>
References: <527622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527622#issuecomment-4615455845
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Hythera somehow I seem to have missed #525592 :/
I added `nix-update-script`, because `nix-shell maintainers/scripts/update.nix --argstr package rustical` did not work otherwise. Given that R.RyanTM is creating update PRs for rustical this PR is obsolete.
