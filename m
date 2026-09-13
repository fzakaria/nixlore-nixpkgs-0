From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Sun, 13 Sep 2026 13:03:39 +0000
Message-ID: <552662.c5653448345@nixpkgs.nixlore.dev>
In-Reply-To: <552662@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#issuecomment-5653448345
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you prefer to merge this PR now (and perhaps open another for the custom-site change) or wait longer?

I'd prefer to merge this "now", but do you want me to combine the last two commits first? The intermediate stage is not really something we need in the git history I think.

After that I'd rather make some progress on the structuredAttrs/strictDeps stuff in other PRs - it's not like people are clamouring for a new custom mirror site functionality...
