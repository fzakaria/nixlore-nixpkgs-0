From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Thu, 05 Nov 2026 13:22:23 +0000
Message-ID: <556271.c6659083006@nixpkgs.nixlore.dev>
In-Reply-To: <556271@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#issuecomment-6659083006
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec At 5adc50831c25, 69 packages on cache.nixos.org have `.modules.yaml` or `.pnpm-workspace-state-v1.json` in their outputs.
