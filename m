From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-replicate: 4.0.0 -> 4.1.0
Date: Sun, 10 May 2026 21:58:57 +0000
Message-ID: <518216.c4416453915@nixpkgs.nixlore.dev>
In-Reply-To: <518216@nixpkgs.nixlore.dev>
References: <518216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518216#issuecomment-4416453915
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cannot reproduce the `singularity` build failure by rebuilding `singularity` on the `master` branch, and `nix why-depends --derivation` shows no depending relation between `singularity` and `zfs-replicate`.

Sorry for the false alarm. It was a bad rebase on my behalf.
