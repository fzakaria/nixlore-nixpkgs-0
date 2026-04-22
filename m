From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.232.2 -> 0.232.3
Date: Wed, 22 Apr 2026 05:35:02 +0000
Message-ID: <512115.c4293802845@nixpkgs.nixlore.dev>
In-Reply-To: <512115@nixpkgs.nixlore.dev>
References: <512115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512115#issuecomment-4293802845
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry it just took me a long time to compute it. Thank you!

For the future, you can just use this command and it updates everything for you:

```nix
nix-shell ./maintainers/scripts/update.nix --argstr package zed-editor
```

Running a review: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/24762099637
