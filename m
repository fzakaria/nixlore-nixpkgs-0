From: "viluon" <viluon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc,craftos-pc-accelerated: add accelerated variant
Date: Tue, 30 Jun 2026 06:58:08 +0000
Message-ID: <532060.c4840717451@nixpkgs.nixlore.dev>
In-Reply-To: <532060@nixpkgs.nixlore.dev>
References: <532060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532060#issuecomment-4840717451
X-GitHub-Login: viluon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the reviews @TornaxO7 & @SuperSandro2000. I like @TornaxO7's suggestion more because it reduces the risk of forgetting an `if`/`lib.optionalString` somewhere or "crossing the wires."

Btw @SuperSandro2000 instead of submitting five reviews with one comment each, you may prefer to begin a review, comment, then submit all comments as a single review. Some 3rd party frontends for GitHub can't do this but at least the web interface can.
