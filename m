From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tdarr: init module
Date: Wed, 04 Mar 2026 05:23:29 +0000
Message-ID: <495417.c3995381360@nixpkgs.nixlore.dev>
In-Reply-To: <495417@nixpkgs.nixlore.dev>
References: <495417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495417#issuecomment-3995381360
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a review of the tests I wrote, added some actually useful tests that query Tdarr's API (which I had completely missed when originally making the tests) so we can ensure that everything is actually working. All tests are passing
