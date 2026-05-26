From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: move hoogle docPackages into passthru
Date: Tue, 26 May 2026 14:28:17 +0000
Message-ID: <524444.r4364563120@nixpkgs.nixlore.dev>
In-Reply-To: <524444@nixpkgs.nixlore.dev>
References: <524444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524444#pullrequestreview-4364563120
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Move `docPackages` into `passthru` so it is still accessible which I assume was the intention of the `inherit`.
