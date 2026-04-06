From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 06 Apr 2026 15:52:33 +0000
Message-ID: <494583.rc3040314146@nixpkgs.nixlore.dev>
In-Reply-To: <494583.patch.d767cd1c72f8@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.patch.d767cd1c72f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3040314146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/meta.nix b/pkgs/by-name/ce/ceph/meta.nix
> @@ -0,0 +1,24 @@
> +{ lib }:

Not sure how to properly do meta.position with that but that is a general problem.
