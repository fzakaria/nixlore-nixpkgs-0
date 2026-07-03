From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pugixml: 1.15 -> 1.16
Date: Fri, 03 Jul 2026 18:28:58 +0000
Message-ID: <532481.r4627521782@nixpkgs.nixlore.dev>
In-Reply-To: <532481@nixpkgs.nixlore.dev>
References: <532481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532481#pullrequestreview-4627521782
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

changelog: https://github.com/zeux/pugixml/releases/tag/v1.16
diff: https://github.com/zeux/pugixml/compare/v1.15...v1.16

lgtm. changelog and diff both look reasonable. built `pugixml` on {x86_64,aarch64}-linux, and a few direct dependents on x86_64-linux just fine.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
