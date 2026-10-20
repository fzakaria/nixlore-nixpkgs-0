From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.{choreographer,kaleido,plotly}: updates
Date: Tue, 20 Oct 2026 15:26:44 +0000
Message-ID: <575385.c6294493693@nixpkgs.nixlore.dev>
In-Reply-To: <575385@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385#issuecomment-6294493693
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This really shouldn't be merged until it's resolved. `plotly` is a direct or indirect dependency of a lot of things and this will break some peoples' darwin configurations if merged as is.

I'll look for a way to bundle chromium that works.
