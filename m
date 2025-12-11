From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] {nixos/,}nh: fix search, add maintainers
Date: Thu, 11 Dec 2025 22:25:10 +0000
Message-ID: <469449.c3644048452@nixpkgs.nixlore.dev>
In-Reply-To: <469449@nixpkgs.nixlore.dev>
References: <469449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469449#issuecomment-3644048452
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux; still works. I'll self-merge this backport: this bugfix is clearly backwards-compatible, and the changes were effectively already reviewed on master. Of course, if I screwed something up, please ping me.
