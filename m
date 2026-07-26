From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: find the driver's graphics configs
Date: Sun, 26 Jul 2026 15:33:27 +0000
Message-ID: <539636.r4782051362@nixpkgs.nixlore.dev>
In-Reply-To: <539636@nixpkgs.nixlore.dev>
References: <539636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539636#pullrequestreview-4782051362
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As @niklaskorz has commented, creating custom relative ICDs is probably redundant and dependent on something else making the required library_path files discoverable.
