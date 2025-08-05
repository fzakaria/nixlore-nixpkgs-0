From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests: recourse into
Date: Tue, 05 Aug 2025 09:50:31 +0000
Message-ID: <430856.c3154419323@nixpkgs.nixlore.dev>
In-Reply-To: <430856@nixpkgs.nixlore.dev>
References: <430856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430856#issuecomment-3154419323
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our ci evals nixpkgs over release-attrpaths-superset.nix where nixpkgs-review is not doing that and thuss the changes in release.nix are not affecting it.
