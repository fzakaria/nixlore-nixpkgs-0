From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] js8call: replace with js8call-improved
Date: Wed, 11 Feb 2026 07:52:49 +0000
Message-ID: <486609.rc2791877095@nixpkgs.nixlore.dev>
In-Reply-To: <486609.rc2791836413@nixpkgs.nixlore.dev>
References: <486609@nixpkgs.nixlore.dev> <486609.rc2791836413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486609#discussion_r2791877095
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/js8call/package.nix b/pkgs/by-name/js/js8call/package.nix

Probably want to either substituteInPlace the desktop file or just keep it the existing name. No real preference
