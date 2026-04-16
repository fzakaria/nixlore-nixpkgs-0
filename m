From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.9.5 -> 2.9.7
Date: Thu, 16 Apr 2026 15:20:09 +0000
Message-ID: <510388.c4261233690@nixpkgs.nixlore.dev>
In-Reply-To: <510388@nixpkgs.nixlore.dev>
References: <510388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510388#issuecomment-4261233690
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The automatic backport procedure has not worked (_the reason is that there were probably some commits against Composer that were not backported before and applying your commits is no longer possible without conflicts_). Do you mind recreating the same PR but against the branch `release-25.11` ?
