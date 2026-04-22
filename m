From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 10.2.2 -> 11.0.0
Date: Wed, 22 Apr 2026 06:29:26 +0000
Message-ID: <502485.rc3121978675@nixpkgs.nixlore.dev>
In-Reply-To: <502485.patch.734846393f8c@nixpkgs.nixlore.dev>
References: <502485@nixpkgs.nixlore.dev> <502485.patch.734846393f8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502485#discussion_r3121978675
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix

Maybe these should be in `nativeCheckInputs`?
