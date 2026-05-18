From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 25.12 -> 26.03
Date: Mon, 18 May 2026 23:53:31 +0000
Message-ID: <504536.c4483237170@nixpkgs.nixlore.dev>
In-Reply-To: <504536@nixpkgs.nixlore.dev>
References: <504536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504536#issuecomment-4483237170
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do get quite a diff. The hashes are put into sources.nix, but stable.nix is used. So a manual copy step is required. We should fix that.
