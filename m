From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: only use postgresqlTestHook if available
Date: Mon, 06 Oct 2025 12:53:01 +0000
Message-ID: <446323.c3371488300@nixpkgs.nixlore.dev>
In-Reply-To: <446323@nixpkgs.nixlore.dev>
References: <446323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446323#issuecomment-3371488300
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite of warp-3.4.9 is failing on aarch64-darwin at the moment. Not sure this relates to Nix 2.31.2 on the builder.
