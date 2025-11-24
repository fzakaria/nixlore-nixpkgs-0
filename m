From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draupnir: remove usage of mkYarnPackage, modernize
Date: Mon, 24 Nov 2025 16:33:13 +0000
Message-ID: <463630.c3571696997@nixpkgs.nixlore.dev>
In-Reply-To: <463630@nixpkgs.nixlore.dev>
References: <463630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463630#issuecomment-3571696997
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if now is a good time to figure out cleaning up the package output?
ie. I don't think we need $src/src to exist in the output?
