From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Fix regression in unregisterised builds
Date: Sat, 07 Feb 2026 21:31:13 +0000
Message-ID: <487958.c3865516159@nixpkgs.nixlore.dev>
In-Reply-To: <487958@nixpkgs.nixlore.dev>
References: <487958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487958#issuecomment-3865516159
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All Hadrian versions fail unregisterised, so they too need this fix.

However, I will leave that out of this PR.
