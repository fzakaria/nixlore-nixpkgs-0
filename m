From: "oliverpool" <oliverpool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hiprompt-gtk: init at 0.10
Date: Mon, 19 Oct 2026 19:40:46 +0000
Message-ID: <572532.rc4318050648@nixpkgs.nixlore.dev>
In-Reply-To: <572532.patch.f06493b77afb@nixpkgs.nixlore.dev>
References: <572532@nixpkgs.nixlore.dev> <572532.patch.f06493b77afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572532#discussion_r4318050648
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/hare-third-party/hare-gi/default.nix b/pkgs/development/hare-third-party/hare-gi/default.nix

Full disclosure: I [proposed this patch](https://lists.sr.ht/~yerinalexey/public-inbox/patches/72004) to remove the need for constructing a derivation gathering the `share/gir-1.0/` files and patching the scripts.
