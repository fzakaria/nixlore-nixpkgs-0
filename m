From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chafa: enable strictDeps, enable structuredAttrs, modernize
Date: Mon, 17 Aug 2026 20:21:13 +0000
Message-ID: <553658.rc3798529203@nixpkgs.nixlore.dev>
In-Reply-To: <553658.rc3797802756@nixpkgs.nixlore.dev>
References: <553658@nixpkgs.nixlore.dev> <553658.rc3797802756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553658#discussion_r3798529203
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chafa/package.nix b/pkgs/by-name/ch/chafa/package.nix

Yes, that's a good point.
I've seen them quite consistently been put at the top, so I went along with that and started pattern-matching on it.
Very subjective I grant it.
