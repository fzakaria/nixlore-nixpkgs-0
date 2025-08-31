From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ghc: 9.8.4 -> 9.10.3; Stackage LTS: 23.27 -> 24.9
Date: Sun, 31 Aug 2025 20:03:22 +0000
Message-ID: <429810.c3240377812@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810#issuecomment-3240377812
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, @wolfgangwalther we are still in the phase of fixing stuff. The stackage bump was not that terrible and we have full visibility now. Most eval errors still stem from the reflex problems, but as written they are mostly orthogonal to this PR.
You can request hydra permissions via https://github.com/NixOS/infra/wiki/Hydra-Accounts#deciding-on-roles. If you tell me the account name you created, I can try to request them on matrix for you.

My two weeks are over, but I will still try to get to the many broken packages that I maintain.
