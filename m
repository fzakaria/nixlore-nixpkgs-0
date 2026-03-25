From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.0.2 -> 1.1.0
Date: Wed, 25 Mar 2026 10:26:18 +0000
Message-ID: <503302.rc2987240499@nixpkgs.nixlore.dev>
In-Reply-To: <503302.patch.389a4006b26c@nixpkgs.nixlore.dev>
References: <503302@nixpkgs.nixlore.dev> <503302.patch.389a4006b26c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503302#discussion_r2987240499
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix

openmpi is missing

```suggestion
      medfile
      mpi
```
