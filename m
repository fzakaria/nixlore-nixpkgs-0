From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plotly: 6.6.0 -> 6.7.0
Date: Wed, 15 Apr 2026 19:26:31 +0000
Message-ID: <509094.c4254845996@nixpkgs.nixlore.dev>
In-Reply-To: <509094@nixpkgs.nixlore.dev>
References: <509094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509094#issuecomment-4254845996
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, the sandbox needs to be off for Darwin (to match Hydra).

Thanks! Last time I tried to research this I couldn't find a conclusive answer regarding what `sandbox` setting Hydra configures for darwin.
