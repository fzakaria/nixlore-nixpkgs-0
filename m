From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python314Packages.aw-core
Date: Mon, 02 Nov 2026 08:19:10 +0000
Message-ID: <579223.c6572405807@nixpkgs.nixlore.dev>
In-Reply-To: <579223@nixpkgs.nixlore.dev>
References: <579223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579223#issuecomment-6572405807
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I guess I was too early and hydra probably didnt have enough time to push the update to the tarballs or something,
[1830848](https://hydra.nixos.org/eval/1830848) jobset, the one that my system has, has the broken package (this is built on the version of nixos-unstable with the broken package)

The new update was almost just pushed and now Im rebuilding:)
