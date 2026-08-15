From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slang-server: init at 0.2.10
Date: Sat, 15 Aug 2026 01:39:23 +0000
Message-ID: <551676.rc3788146976@nixpkgs.nixlore.dev>
In-Reply-To: <551676.rc3763987793@nixpkgs.nixlore.dev>
References: <551676@nixpkgs.nixlore.dev> <551676.rc3763987793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551676#discussion_r3788146976
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slang-server/package.nix b/pkgs/by-name/sl/slang-server/package.nix

I looked into this but it seems overkill since the values here are hardcoded. The user can't modify them.
