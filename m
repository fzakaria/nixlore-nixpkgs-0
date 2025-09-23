From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.*.nix-update: support 1.13.0+
Date: Tue, 23 Sep 2025 08:00:14 +0000
Message-ID: <445306.c3322845986@nixpkgs.nixlore.dev>
In-Reply-To: <445306@nixpkgs.nixlore.dev>
References: <445306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445306#issuecomment-3322845986
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This got fixed in a follow-up PR: https://github.com/Mic92/nix-update/pull/463

It's also been pushed as a release (see: https://github.com/Mic92/nix-update/releases/tag/1.13.1). I think we could just bump the normal derivation revision instead of having this patch.
