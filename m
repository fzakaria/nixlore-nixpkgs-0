From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix double xprofile sourcing
Date: Sun, 03 May 2026 15:40:59 +0000
Message-ID: <432404.rc3178346119@nixpkgs.nixlore.dev>
In-Reply-To: <432404.patch.e935d551228b@nixpkgs.nixlore.dev>
References: <432404@nixpkgs.nixlore.dev> <432404.patch.e935d551228b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432404#discussion_r3178346119
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/display-managers.nix b/nixos/tests/display-managers.nix

nit: I'd give this a more specific name. "display-managers" is a very ambitious name for a test.
