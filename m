From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.blt: init at 2.5.3
Date: Sat, 10 Oct 2026 20:29:22 +0000
Message-ID: <567657.rc4239104967@nixpkgs.nixlore.dev>
In-Reply-To: <567657.rc4236998552@nixpkgs.nixlore.dev>
References: <567657@nixpkgs.nixlore.dev> <567657.rc4236998552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567657#discussion_r4239104967
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/bl/blt/package.nix b/pkgs/development/tcl-modules/by-name/bl/blt/package.nix

I'd prefer not to. I have never interacted with the Debian bug report mechanism, and I feel like a Debian maintainer might not be super keen to hear that a different distro using a different toolchain but using their patch series triggers and overflow. And original upstream surely does not care anymore.
