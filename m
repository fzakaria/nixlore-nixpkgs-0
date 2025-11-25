From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Tue, 25 Nov 2025 16:44:47 +0000
Message-ID: <456481.c3576577374@nixpkgs.nixlore.dev>
In-Reply-To: <456481@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#issuecomment-3576577374
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the pagination, because it's not worth the bother for now, we don't have more than 100 reviews, even in https://github.com/NixOS/nixpkgs/pull/441048 :)

I also rebased on top of master to fix conflicts with https://github.com/NixOS/nixpkgs/pull/464046

@wolfgangwalther Can you please do another review and tell me how this can be tested? I think it should be almost ready
