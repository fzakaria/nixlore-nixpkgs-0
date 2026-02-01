From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: fix sshd.conf check referencing package's extra outputs
Date: Sun, 01 Feb 2026 18:14:12 +0000
Message-ID: <479779.r3736395254@nixpkgs.nixlore.dev>
In-Reply-To: <479779@nixpkgs.nixlore.dev>
References: <479779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479779#pullrequestreview-3736395254
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've not dug into all the underlying logic for `system.checks`, but this seems like a sensible and safe change to me.

Reviewed-by: me-and <me-and@users.noreply.github.com>
