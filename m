From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypaper-engine: 3.1.1 -> 3.3.0
Date: Mon, 19 Oct 2026 05:45:34 +0000
Message-ID: <575821.rc4310684317@nixpkgs.nixlore.dev>
In-Reply-To: <575821.rc4310682412@nixpkgs.nixlore.dev>
References: <575821@nixpkgs.nixlore.dev> <575821.rc4310682412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575821#discussion_r4310684317
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waypaper-engine/package.nix b/pkgs/by-name/wa/waypaper-engine/package.nix

with `patchPhase` removed, this is not required anymore.
