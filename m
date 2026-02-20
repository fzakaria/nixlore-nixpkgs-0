From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] meta.problems: Custom package problems [RFC127]
Date: Fri, 20 Feb 2026 13:45:28 +0000
Message-ID: <478539.rc2833273027@nixpkgs.nixlore.dev>
In-Reply-To: <478539.rc2729511823@nixpkgs.nixlore.dev>
References: <478539@nixpkgs.nixlore.dev> <478539.rc2729511823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478539#discussion_r2833273027
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix

Turns out these values are not even used so far, so I'm removing them in the next push :)
