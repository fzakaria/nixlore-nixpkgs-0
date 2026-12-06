From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: 0.12b -> 0.13b
Date: Sun, 06 Dec 2026 00:27:30 +0000
Message-ID: <584256.c7448379920@nixpkgs.nixlore.dev>
In-Reply-To: <584256@nixpkgs.nixlore.dev>
References: <584256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584256#issuecomment-7448379920
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not an obvious one unfortunately. The logs show ~200 lines.  Checking the `.debug` output in case it's the problem succeeds locally.

Builds that took too long to produce output (in the past) generated different errors: https://github.com/NixOS/nixpkgs/pull/519323
