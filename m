From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: simplify airgap images passthru
Date: Wed, 03 Sep 2025 15:42:48 +0000
Message-ID: <434812.r3181259480@nixpkgs.nixlore.dev>
In-Reply-To: <434812@nixpkgs.nixlore.dev>
References: <434812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434812#pullrequestreview-3181259480
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, manually running `nix-shell ./maintainers/scripts/update.nix --argstr package k3s` looks to update the files as expected.

Reviewed-by: wrmilling <wrmilling@users.noreply.github.com>
