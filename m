From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] proton-cli: 2.2.3 -> 3.4.0
Date: Sat, 22 Aug 2026 10:42:55 +0000
Message-ID: <553470.r4999957599@nixpkgs.nixlore.dev>
In-Reply-To: <553470@nixpkgs.nixlore.dev>
References: <553470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553470#pullrequestreview-4999957599
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems to be working fine (neat idea, btw!).

I've looked around if we have a policy for when upstream renames a binary and I couldn't find anything specific, just a couple of precedents that keeping both names is fine (see e.g. https://github.com/NixOS/nixpkgs/pull/527809/changes).

Similarly to the case with super-productivity, I think the rename should go to release notes and other than that LGTM!
