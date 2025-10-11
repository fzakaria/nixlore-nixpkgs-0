From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetrio-desktop: 9 -> 10
Date: Sat, 11 Oct 2025 09:37:36 +0000
Message-ID: <443655.c3393115140@nixpkgs.nixlore.dev>
In-Reply-To: <443655@nixpkgs.nixlore.dev>
References: <443655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443655#issuecomment-3393115140
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, but then explicitly set `meta.broken` to `true` for `tetrito-plus`. Add a comment explaining why it is broken and why this tradeoff was chosen.
