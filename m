From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] equibop: 2.1.7 -> 3.1.7
Date: Fri, 05 Dec 2025 14:58:48 +0000
Message-ID: <456790.c3617264435@nixpkgs.nixlore.dev>
In-Reply-To: <456790@nixpkgs.nixlore.dev>
References: <456790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456790#issuecomment-3617264435
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some randomness causing the hash for the bunDeps(node-modules) to change, (one binary file called esbuild) when something changes in nixpkgs. Not much besides that
