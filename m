From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: 1.0.20 -> 1.1.0
Date: Sat, 20 Sep 2025 21:06:51 +0000
Message-ID: <444445.c3315257839@nixpkgs.nixlore.dev>
In-Reply-To: <444445@nixpkgs.nixlore.dev>
References: <444445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444445#issuecomment-3315257839
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#444403 also bumps chromadb, but is more focused on replacing the fetchzip call with fetchFromGitHub (fetchzip` isn't always deterministic). Will rebase that atop this.
