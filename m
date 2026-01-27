From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: kombuchaPatches: 80f87fd -> 05927db
Date: Tue, 27 Jan 2026 12:48:02 +0000
Message-ID: <484361.rc2731854531@nixpkgs.nixlore.dev>
In-Reply-To: <484361.rc2731711752@nixpkgs.nixlore.dev>
References: <484361@nixpkgs.nixlore.dev> <484361.rc2731711752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484361#discussion_r2731854531
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix

We can just change it to `base` I think. They are not using staging anymore they are using the 11.0 version
