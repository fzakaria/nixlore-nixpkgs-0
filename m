From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fluxcd: 2.9.6 -> 2.10.0, update maintainers, rec to finalAttrs, fix update script
Date: Sat, 31 Oct 2026 10:31:10 +0000
Message-ID: <581077.r5722313269@nixpkgs.nixlore.dev>
In-Reply-To: <581077@nixpkgs.nixlore.dev>
References: <581077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581077#pullrequestreview-5722313269
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks! I think we should use `buildGoModule` or add a short comment about why 1.27 is needed.
