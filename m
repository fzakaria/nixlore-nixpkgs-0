From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] zellij: 0.43.1 -> 0.44.0
Date: Mon, 20 Apr 2026 07:54:30 +0000
Message-ID: <511674.c4278805476@nixpkgs.nixlore.dev>
In-Reply-To: <511674@nixpkgs.nixlore.dev>
References: <511674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511674#issuecomment-4278805476
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer you reviewd the PR to master, maybe you could also have a look at this. Since 0.44.0 has no breaking changes, this release should qualify for stable.

After merging this in, PR https://github.com/NixOS/nixpkgs/pull/507617 should also be backported and merged.
