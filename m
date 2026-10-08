From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipmunk: 7.0.3 -> 7.0.3-unstable-2026-01-08
Date: Thu, 08 Oct 2026 19:30:15 +0000
Message-ID: <565373.rc4223286851@nixpkgs.nixlore.dev>
In-Reply-To: <565373.rc4221267253@nixpkgs.nixlore.dev>
References: <565373@nixpkgs.nixlore.dev> <565373.rc4221267253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565373#discussion_r4223286851
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chipmunk/package.nix b/pkgs/by-name/ch/chipmunk/package.nix

The binary doesn't get added to the output by default, only the lib.
