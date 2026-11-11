From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LXC: lxc-copy host-context hostname update follows symlink
Date: Wed, 11 Nov 2026 10:46:36 +0000
Message-ID: <584407.c6793753697@nixpkgs.nixlore.dev>
In-Reply-To: <584407@nixpkgs.nixlore.dev>
References: <584407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584407#issuecomment-6793753697
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix: #586672 (backport of [lxc/lxc@6424a91](https://github.com/lxc/lxc/commit/6424a91a55efc54edc25ca46e9165bd9f35b50b7) + [lxc/lxc@fa12709](https://github.com/lxc/lxc/commit/fa12709a79c2b63b3918297d7505108fcc840eb6) until an upstream release carries them)
