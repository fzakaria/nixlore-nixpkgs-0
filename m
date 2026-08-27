From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cage: add option to restart service if changed
Date: Thu, 27 Aug 2026 21:28:25 +0000
Message-ID: <479381.r5045824247@nixpkgs.nixlore.dev>
In-Reply-To: <479381@nixpkgs.nixlore.dev>
References: <479381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479381#pullrequestreview-5045824247
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think the attribute set scoping is an improvement and nice.
Also exposing the restartIfChanges makes sense for this compositor when `program` changes for example

Reviewed-by: gabyx <gabyx@users.noreply.github.com>
