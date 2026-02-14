From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] go,buildGoModule: 1.25 -> 1.26; go_1_24,buildGo124Module: remove
Date: Sat, 14 Feb 2026 17:21:46 +0000
Message-ID: <490142.c3902202605@nixpkgs.nixlore.dev>
In-Reply-To: <490142@nixpkgs.nixlore.dev>
References: <490142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490142#issuecomment-3902202605
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * criticality-score - @wamserma

[criticality-score](https://github.com/ossf/criticality_score) seems pretty much abandoned (e.g. the CSV linked from the README stopped updating more than half a year ago and nobody cares).
-> Remove instead of marking it broken.
