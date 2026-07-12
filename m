From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timbreid: move to by-name/, replace explicit phases with nix flags
Date: Sun, 12 Jul 2026 15:11:17 +0000
Message-ID: <540871.rc3566553353@nixpkgs.nixlore.dev>
In-Reply-To: <540871.patch.cc4f407d133e@nixpkgs.nixlore.dev>
References: <540871@nixpkgs.nixlore.dev> <540871.patch.cc4f407d133e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540871#discussion_r3566553353
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timbreid/package.nix b/pkgs/by-name/ti/timbreid/package.nix

It would be nice to remove all the `.~` that clutter the outputs :)
