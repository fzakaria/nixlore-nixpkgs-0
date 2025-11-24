From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draupnir: remove usage of mkYarnPackage, modernize
Date: Mon, 24 Nov 2025 17:19:10 +0000
Message-ID: <463630.c3571892030@nixpkgs.nixlore.dev>
In-Reply-To: <463630@nixpkgs.nixlore.dev>
References: <463630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463630#issuecomment-3571892030
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently deploying in prod as a smoke test - do you think it'd be reasonable to add `--add-flags --enable-source-maps` to the wrapper to enable sourcemap support in nodejs?
