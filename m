From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.90.7 -> 1.90.8
Date: Wed, 19 Nov 2025 17:46:10 +0000
Message-ID: <463235.c3553947999@nixpkgs.nixlore.dev>
In-Reply-To: <463235@nixpkgs.nixlore.dev>
References: <463235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463235#issuecomment-3553947999
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> merge conflict, also did you check that the vendorHash was still the same?

Yep, I reset both to `lib.fakeHash` before attempting `nix-build`. Let me rebase.
