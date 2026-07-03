From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add build time syntax validation
Date: Fri, 03 Jul 2026 12:35:23 +0000
Message-ID: <474858.r4625794507@nixpkgs.nixlore.dev>
In-Reply-To: <474858@nixpkgs.nixlore.dev>
References: <474858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474858#pullrequestreview-4625794507
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried filing a PR against nginx for this?

I think having syntax-checks on build-time rather than deploy-time isn't uncommon. And I'm not a fan of having a downstream-patch for this tbh.
