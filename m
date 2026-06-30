From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: 1.11.1 -> 1.11.1-unstable-2026-06-30
Date: Tue, 30 Jun 2026 16:13:36 +0000
Message-ID: <537075.c4845622014@nixpkgs.nixlore.dev>
In-Reply-To: <537075@nixpkgs.nixlore.dev>
References: <537075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537075#issuecomment-4845622014
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it reasonable to cherry pick the CVE fixing commits, instead of pulling a whole new untagged version with everything that comes with it, like the patch that already was in the package before this update? @l0b0 if you have looked into this?

Yes, that was the goal of [the original PR](https://github.com/NixOS/nixpkgs/pull/533237).
