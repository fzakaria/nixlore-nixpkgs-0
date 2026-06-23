From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: abort if we didn't connect to the backdoor in 5 minutes
Date: Tue, 23 Jun 2026 18:06:53 +0000
Message-ID: <534682.r4555894276@nixpkgs.nixlore.dev>
In-Reply-To: <534682@nixpkgs.nixlore.dev>
References: <534682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534682#pullrequestreview-4555894276
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems good. I've seen a lot of such instances due to lack of synchronisation during test startup / other flakiness that I never was able to figure out.
