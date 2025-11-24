From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: use `__structuredAttrs = true` and pass `curlOptsList` and `sparseCheckout` as lists
Date: Mon, 24 Nov 2025 20:21:49 +0000
Message-ID: <464475.c3572575192@nixpkgs.nixlore.dev>
In-Reply-To: <464475@nixpkgs.nixlore.dev>
References: <464475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464475#issuecomment-3572575192
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The message above said that I removed a bunch of other reviewers while requesting one, which I was not intended to. How come?

That's a timing thing - if you happen to open the list of reviewers to select from before CI requests reviews, then CI does it, and then you close the dropdown, you will magically deselect all others again.
