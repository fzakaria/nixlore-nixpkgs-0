From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pick: update repository owner
Date: Wed, 16 Sep 2026 04:33:13 +0000
Message-ID: <559874.c5692078588@nixpkgs.nixlore.dev>
In-Reply-To: <559874@nixpkgs.nixlore.dev>
References: <559874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559874#issuecomment-5692078588
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've verified that the hash indeed remains the same, by setting it blank and comparing to the hash `nix build .#python3Packages.pick` spits out.
