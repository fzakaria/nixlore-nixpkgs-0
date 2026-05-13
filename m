From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: fix python autoconfig + set strictDeps, boost191: init at 1.91.0
Date: Wed, 13 May 2026 22:51:17 +0000
Message-ID: <519782.c4445796717@nixpkgs.nixlore.dev>
In-Reply-To: <519782@nixpkgs.nixlore.dev>
References: <519782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519782#issuecomment-4445796717
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build .#boost1{78,79,80,81,82,83,86,87,88,89,90,91} .#python31{3,4}Packages.boost` seems ok
