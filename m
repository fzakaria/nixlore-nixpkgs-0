From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Mon, 04 Aug 2025 10:08:50 +0000
Message-ID: <430490.c3149936533@nixpkgs.nixlore.dev>
In-Reply-To: <430490@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#issuecomment-3149936533
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'd like to apologize for this important missing feature.
We don't have option rendering for these kinds of modules yet.
- https://github.com/NixOS/nixpkgs/issues/428084

I've just opened a ~hacky~ pragmatic PR to address this issue until we come up with a nicer solution.
- #430876
