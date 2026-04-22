From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hs-opentelemetry-{exporter-handle,exporter-in-memory,instrumentation-{conduit,hspec,persistent,postgresql-simple,tasty,wai},utils-exceptions}: unbreak
Date: Wed, 22 Apr 2026 19:58:09 +0000
Message-ID: <512285.r4157476046@nixpkgs.nixlore.dev>
In-Reply-To: <512285@nixpkgs.nixlore.dev>
References: <512285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512285#pullrequestreview-4157476046
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The additions to broken.yaml seem to be partially unrelated (i.e. no (indirect) dependency on the changed packages). Couldn't really make sense of it.
