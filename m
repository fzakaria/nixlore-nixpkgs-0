From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.microhs: fix eval
Date: Sat, 18 Apr 2026 15:17:40 +0000
Message-ID: <510899.c4273982800@nixpkgs.nixlore.dev>
In-Reply-To: <510899@nixpkgs.nixlore.dev>
References: <510899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510899#issuecomment-4273982800
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't find the eval error that this fixes

`nix-env -qaP --out-path -A haskell.packages.microhs -f .`
