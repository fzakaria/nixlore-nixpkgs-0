From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-vibe: 2.7.3 -> 2.9.2
Date: Tue, 14 Apr 2026 15:34:13 +0000
Message-ID: <508679.c4245167828@nixpkgs.nixlore.dev>
In-Reply-To: <508679@nixpkgs.nixlore.dev>
References: <508679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508679#issuecomment-4245167828
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest is 2.7.5: https://github.com/mistralai/mistral-vibe/releases/tag/v2.7.5

A nice development is that `textual-speedups` finally got a license: https://github.com/willmcgugan/textual-speedups/commit/5f01ad052564ca1ac14ecf33a69c6d39be17a8af
But no release with that license has been made, yet.  I assume we cannot set a license in nixpkgs until the release artifact itself contains the license file?
See https://github.com/willmcgugan/textual-speedups/issues/2.
