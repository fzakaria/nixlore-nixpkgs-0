From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] js8call: replace with js8call-improved
Date: Wed, 11 Feb 2026 08:19:19 +0000
Message-ID: <486609.rc2791965500@nixpkgs.nixlore.dev>
In-Reply-To: <486609.rc2791836413@nixpkgs.nixlore.dev>
References: <486609@nixpkgs.nixlore.dev> <486609.rc2791836413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486609#discussion_r2791965500
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/js8call/package.nix b/pkgs/by-name/js/js8call/package.nix

I changed it back to the original `JS8Call` for now. If the concern is that people might not know what to type, maybe we could provide a symlink?
