From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickemu: 4.9.7 -> 4.9.7-unstable-2025-12-10
Date: Tue, 30 Dec 2025 02:36:58 +0000
Message-ID: <470750.rc2652103168@nixpkgs.nixlore.dev>
In-Reply-To: <470750.rc2643273172@nixpkgs.nixlore.dev>
References: <470750@nixpkgs.nixlore.dev> <470750.rc2643273172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470750#discussion_r2652103168
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix

Both are okay, I think.You can add `version = 4.9.7` or change version string in the package. The latter may be preferred but be careful of compatibility issues
