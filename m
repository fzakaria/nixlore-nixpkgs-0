From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.globus-sdk: 3.63.0 -> 4.3.1
Date: Sat, 07 Feb 2026 02:04:16 +0000
Message-ID: <448486.c3863339152@nixpkgs.nixlore.dev>
In-Reply-To: <448486@nixpkgs.nixlore.dev>
References: <448486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448486#issuecomment-3863339152
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra builds for Darwin with sandbox=false. `nixpkgs-review` works under those conditions as you can see above.

We don't need to knowingly avoid fixing a package with sandbox enabled, though.
