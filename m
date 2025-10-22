From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagelol: fix build with cmake4, mark as broken on darwin
Date: Wed, 22 Oct 2025 00:39:16 +0000
Message-ID: <454208.r3363188569@nixpkgs.nixlore.dev>
In-Reply-To: <454208@nixpkgs.nixlore.dev>
References: <454208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454208#pullrequestreview-3363188569
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff and nixpkgs-review LGTM. The marking as broken on Darwin seems correct (it hasn't built on Darwin [since January](https://hydra.nixos.org/build/282874152)), but ideally the commit message would mention that.

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
