From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] pkgs/build-support: performance improvements for key fetchers
Date: Tue, 17 Nov 2026 03:18:58 +0000
Message-ID: <589252.rc4594850642@nixpkgs.nixlore.dev>
In-Reply-To: <589252.rc4594745986@nixpkgs.nixlore.dev>
References: <589252@nixpkgs.nixlore.dev> <589252.rc4594745986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589252#discussion_r4594850642
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix

And I'll add the tests too, just to ensure nobody ever regresses this in the future.
