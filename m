From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchutils: enable structuredAttrs, use finalAttrs
Date: Thu, 20 Aug 2026 10:14:19 +0000
Message-ID: <552678.rc3820608394@nixpkgs.nixlore.dev>
In-Reply-To: <552678.rc3786915605@nixpkgs.nixlore.dev>
References: <552678@nixpkgs.nixlore.dev> <552678.rc3786915605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552678#discussion_r3820608394
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/patchutils/generic.nix b/pkgs/tools/text/patchutils/generic.nix

`enableParallelTesting` is not a thing, unfortunately.
