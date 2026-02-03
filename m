From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik,authentik-outposts: 2025.10.1 -> 2025.12.3
Date: Tue, 03 Feb 2026 15:27:14 +0000
Message-ID: <485210.rc2759648831@nixpkgs.nixlore.dev>
In-Reply-To: <485210.patch.1c5484ef9b2b@nixpkgs.nixlore.dev>
References: <485210@nixpkgs.nixlore.dev> <485210.patch.1c5484ef9b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485210#discussion_r2759648831
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-kadmin-rs/default.nix b/pkgs/development/python-modules/python-kadmin-rs/default.nix

Heimdal should be added here too. See https://github.com/authentik-community/kadmin-rs/#about-compilation for specific settings that might be needed
