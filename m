From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksa: init at 2026.5.7.4397
Date: Thu, 19 Feb 2026 23:51:05 +0000
Message-ID: <492242.rc2830695505@nixpkgs.nixlore.dev>
In-Reply-To: <492242.rc2830288637@nixpkgs.nixlore.dev>
References: <492242@nixpkgs.nixlore.dev> <492242.rc2830288637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492242#discussion_r2830695505
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksa/package.nix b/pkgs/by-name/ks/ksa/package.nix

Tested, does not work, `couldn't find a valid icu package`.
Unsure why, works with `wrapProgram` tho
