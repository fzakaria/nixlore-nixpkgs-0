From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.115.0 -> 0.115.1
Date: Tue, 25 Aug 2026 12:23:50 +0000
Message-ID: <556319.c5410321709@nixpkgs.nixlore.dev>
In-Reply-To: <556319@nixpkgs.nixlore.dev>
References: <556319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556319#issuecomment-5410321709
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I had run `nixpkgs-review` on the `rev` before opening the PR, the run against the PR did directly push the results.
So since the change to `inherit` effectively didn't change the derivation the `nixpkgs-review` result still stays the same, so technically the botched up order of first review then force-push should not matter. If you wish though, I can once more post the results.
