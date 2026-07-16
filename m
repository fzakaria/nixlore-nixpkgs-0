From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capnproto: fix static/cross compilation
Date: Thu, 16 Jul 2026 08:11:17 +0000
Message-ID: <528851.rc3593689461@nixpkgs.nixlore.dev>
In-Reply-To: <528851.patch.e2a1dcb873d7@nixpkgs.nixlore.dev>
References: <528851@nixpkgs.nixlore.dev> <528851.patch.e2a1dcb873d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528851#discussion_r3593689461
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capnproto/package.nix b/pkgs/by-name/ca/capnproto/package.nix

`binutils` not needed anymore
