From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: Pass `env.RUSTFLAGS` only when specified or needed to fix builds
Date: Mon, 24 Nov 2025 22:39:52 +0000
Message-ID: <464707.r3502499393@nixpkgs.nixlore.dev>
In-Reply-To: <464707@nixpkgs.nixlore.dev>
References: <464707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464707#pullrequestreview-3502499393
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick fix, I tested this with the previously failing build which works now :)
