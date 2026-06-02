From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _3270font: modernize derivation, add webfont output
Date: Tue, 02 Jun 2026 21:31:04 +0000
Message-ID: <527297.rc3344545965@nixpkgs.nixlore.dev>
In-Reply-To: <527297.patch.49762deec59f@nixpkgs.nixlore.dev>
References: <527297@nixpkgs.nixlore.dev> <527297.patch.49762deec59f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527297#discussion_r3344545965
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_3/_3270font/package.nix b/pkgs/by-name/_3/_3270font/package.nix

This could be replaced by `installFonts`
