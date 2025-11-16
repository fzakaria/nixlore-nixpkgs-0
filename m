From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvi: fix build, use debian patches, and enable widechar support
Date: Sun, 16 Nov 2025 10:55:28 +0000
Message-ID: <442968.r3470046535@nixpkgs.nixlore.dev>
In-Reply-To: <442968@nixpkgs.nixlore.dev>
References: <442968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442968#pullrequestreview-3470046535
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, there are multiple different `nvi` PRs right now:
- https://github.com/NixOS/nixpkgs/pull/410629 (focus in fixing darwin)
- https://github.com/NixOS/nixpkgs/pull/461954 (this one uses unstable, but has the advantage of not needing as many patches)

Let's coordinate to get one of those merged. CC @Aleksanaa @suominen.
