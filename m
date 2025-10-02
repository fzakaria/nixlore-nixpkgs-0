From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrent-rasterbar: fix pkgconfig file
Date: Thu, 02 Oct 2025 11:38:56 +0000
Message-ID: <447945.c3360753574@nixpkgs.nixlore.dev>
In-Reply-To: <447945@nixpkgs.nixlore.dev>
References: <447945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447945#issuecomment-3360753574
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the tracking issue for these kinds of problems https://github.com/NixOS/nixpkgs/issues/144170, the various linked PRs have the cmake side fixes if someone wants to make a patch and submit to upstream

The hook to check for }// was added in https://github.com/NixOS/nixpkgs/pull/172347#discussion_r869932122
