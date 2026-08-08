From: "vomba" <vomba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubie: 0.26.1 -> 0.28.0
Date: Sat, 08 Aug 2026 09:27:22 +0000
Message-ID: <502462.c5225511819@nixpkgs.nixlore.dev>
In-Reply-To: <502462@nixpkgs.nixlore.dev>
References: <502462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502462#issuecomment-5225511819
X-GitHub-Login: vomba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseded by https://github.com/NixOS/nixpkgs/pull/550433

This auto-update still uses `owner = "sbstp"`, but master has moved to `kubie-org`. Merging this as-is would regress the source owner.
