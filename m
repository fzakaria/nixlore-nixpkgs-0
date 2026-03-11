From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] k3s: update all packages
Date: Wed, 11 Mar 2026 19:32:12 +0000
Message-ID: <498764.r3932025523@nixpkgs.nixlore.dev>
In-Reply-To: <498764@nixpkgs.nixlore.dev>
References: <498764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498764#pullrequestreview-3932025523
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> nix build .#k3s_1_{32,33,34,35}.passthru.tests.{single-node,multi-node,etcd,auto-deploy,configuration}

Tests good for me in `x86_64-linux`.

Reviewed-by: superherointj <superherointj@users.noreply.github.com>
