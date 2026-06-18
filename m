From: "vmfunc" <vmfunc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry-browser: init at 0.1.11
Date: Thu, 18 Jun 2026 07:54:09 +0000
Message-ID: <532910.c4739419092@nixpkgs.nixlore.dev>
In-Reply-To: <532910@nixpkgs.nixlore.dev>
References: <532910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532910#issuecomment-4739419092
X-GitHub-Login: vmfunc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the red checks are the ci/pinned.json bootstrap hitting a hash mismatch on tooling.. not this package. aarch64-darwin eval is green and local nixpkgs-review builds it clean. will rebase later onto master to re-trigger once the cache settles.
