From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.langchain-{community,experimental,mongodb}: fixes
Date: Tue, 06 Jan 2026 18:58:58 +0000
Message-ID: <476504.c3715920498@nixpkgs.nixlore.dev>
In-Reply-To: <476504@nixpkgs.nixlore.dev>
References: <476504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476504#issuecomment-3715920498
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757 the reason x86_64-darwin isn't building is that clang fails to build. Out of scope for this fix.
