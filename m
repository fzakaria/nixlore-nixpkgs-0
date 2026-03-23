From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: 183 -> 199
Date: Mon, 23 Mar 2026 18:02:36 +0000
Message-ID: <502283.c4112657299@nixpkgs.nixlore.dev>
In-Reply-To: <502283@nixpkgs.nixlore.dev>
References: <502283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502283#issuecomment-4112657299
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that's just an issue with [GitHub actions](https://github.com/NixOS/nixpkgs/pull/483352#issuecomment-3795108440). It [works](https://github.com/Stebalien/nixpkgs-review-gha/actions/runs/23450208816) without the sandbox (in GitHub actions), modulo https://github.com/NixOS/nixpkgs/pull/483431.
