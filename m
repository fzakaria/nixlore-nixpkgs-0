From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 2.12.0 -> 2.13.0
Date: Sat, 08 Aug 2026 12:11:25 +0000
Message-ID: <550209.c5226043170@nixpkgs.nixlore.dev>
In-Reply-To: <550209@nixpkgs.nixlore.dev>
References: <550209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550209#issuecomment-5226043170
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trggered https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/31255994953/job/93099411601 to only show pocket-id drv in the logs. My previous nixpkgs-review has other logs mixed in because I added passthru.tests. 

I think it might be a simple __darwinAllowLocalNetworking option to fix this?
