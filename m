From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use mkEnableOption for nixos options that manually do basically the same
Date: Mon, 16 Nov 2026 12:17:10 +0000
Message-ID: <587816.r5919812775@nixpkgs.nixlore.dev>
In-Reply-To: <587816@nixpkgs.nixlore.dev>
References: <587816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587816#pullrequestreview-5919812775
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Finally found it, changes for glitchtip look ok. Didn't test, but the nixos test covers the createLocally so it should be fine.

Reviewed-by: felbinger <felbinger@users.noreply.github.com>
