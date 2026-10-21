From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macfanctld: init at f958bb1860f598ba92f9dc2880cad8892124099e
Date: Wed, 21 Oct 2026 08:03:45 +0000
Message-ID: <575329.c6311129472@nixpkgs.nixlore.dev>
In-Reply-To: <575329@nixpkgs.nixlore.dev>
References: <575329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575329#issuecomment-6311129472
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really dont know if we should add this to nixpkgs, the latest commits are from 14 years ago, from the name and description (I assume) it has to do with Mac (-> therefor nix-darwin), but you built for x86 linux, we cant add Changelog to the package.nix. Lastly the init at <commit hash> is ugly, dont know if even covered by the CONTRIBUTION.md.
From my part i suggest closing this PR and switch to something newer and better maintained.
