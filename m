From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] fluxer-server: init at 0-unstable-2026-10-25
Date: Wed, 28 Oct 2026 22:58:20 +0000
Message-ID: <569846.c6482870561@nixpkgs.nixlore.dev>
In-Reply-To: <569846@nixpkgs.nixlore.dev>
References: <569846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569846#issuecomment-6482870561
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up squashing all the packages into one, that was the best solution I could see to reduce build and fetch overhead while still keeping the package easily overidable.

Haven't rebased the commits yet to make the review a bit easier but other than that I think I managed to incorporate all your feedback
