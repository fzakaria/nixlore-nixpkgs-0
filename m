From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-runner: 18.11.2 -> 18.11.3
Date: Wed, 13 May 2026 11:02:34 +0000
Message-ID: <519748.r4280868712@nixpkgs.nixlore.dev>
In-Reply-To: <519748@nixpkgs.nixlore.dev>
References: <519748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519748#pullrequestreview-4280868712
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS test succeeded for `x86_64-linux`. However, it no longer evaluates without `NIXPKGS_ALLOW_UNFREE=1` since #516986.
