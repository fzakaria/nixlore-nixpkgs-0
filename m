From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.buildRedistHook: remove fixupPropagatedBuildOutputsForMultipleOutputs fix
Date: Tue, 29 Sep 2026 16:57:26 +0000
Message-ID: <568318.r5355814958@nixpkgs.nixlore.dev>
In-Reply-To: <568318@nixpkgs.nixlore.dev>
References: <568318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568318#pullrequestreview-5355814958
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approving because applying this on top of https://github.com/NixOS/nixpkgs/pull/566305 fixes the failed builds.

I don't have a way to _prove_ this (I don't think `nixpkgs-review` supports stacking PRs).

Reviewed-by: thefossguy <thefossguy@users.noreply.github.com>
