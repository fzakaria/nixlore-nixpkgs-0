From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp: 2.4.0 -> 2.5.0
Date: Thu, 13 Nov 2025 12:50:41 +0000
Message-ID: <451885.c3527667399@nixpkgs.nixlore.dev>
In-Reply-To: <451885@nixpkgs.nixlore.dev>
References: <451885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451885#issuecomment-3527667399
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl this is finally ready, CI green both here and on https://github.com/rocq-community/coq-nix-toolbox/pull/402 (we loose coqPackages.jasmin as expected and odd-order for <= 9.0 (odd-order being now only compatible with Rocq >= 9.1))
