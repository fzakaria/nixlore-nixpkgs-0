From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc: nightly-2026-11-09-9e85de7 -> 0.1.0
Date: Mon, 30 Nov 2026 16:54:13 +0000
Message-ID: <594190.r6116337965@nixpkgs.nixlore.dev>
In-Reply-To: <594190@nixpkgs.nixlore.dev>
References: <594190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594190#pullrequestreview-6116337965
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please check the `build.zig.zon.nix` is still up to date? I tried regenerating it locally and got a pretty large diff, but maybe I'm just doing something wrong?

Also, should we backport this to 26.11?
