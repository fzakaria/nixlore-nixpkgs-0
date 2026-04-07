From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsdist: 2.0.2 -> 2.0.3
Date: Tue, 07 Apr 2026 22:18:33 +0000
Message-ID: <507601.rc3048164435@nixpkgs.nixlore.dev>
In-Reply-To: <507601.rc3048025457@nixpkgs.nixlore.dev>
References: <507601@nixpkgs.nixlore.dev> <507601.rc3048025457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507601#discussion_r3048164435
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnsdist/package.nix b/pkgs/by-name/dn/dnsdist/package.nix

@liberodark you can remove `fetchpatch` from the list of arguments.
