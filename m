From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nilaway: 0-unstable-2025-03-07 -> 0-unstable-2026-09-18, cleanup
Date: Mon, 19 Oct 2026 15:31:23 +0000
Message-ID: <565034.c6270969592@nixpkgs.nixlore.dev>
In-Reply-To: <565034@nixpkgs.nixlore.dev>
References: <565034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565034#issuecomment-6270969592
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a weird error, it's very unusual for tests to just `signal: killed` with no stack trace :/ And I'm certain it didn't fail on my local build.

I'll have to investigate or maybe just turn off tests globally
