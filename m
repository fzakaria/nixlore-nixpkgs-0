From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: mark broken on x86_64-darwin
Date: Mon, 23 Mar 2026 01:20:45 +0000
Message-ID: <502065.c4107432311@nixpkgs.nixlore.dev>
In-Reply-To: <502065@nixpkgs.nixlore.dev>
References: <502065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502065#issuecomment-4107432311
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need hydra to stop retrying these builds. They needlessly cost capacity.
