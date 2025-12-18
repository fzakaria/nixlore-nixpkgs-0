From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grunt-cli: init at 1.5.0, nodePackages.grunt-cli: drop
Date: Thu, 18 Dec 2025 18:40:00 +0000
Message-ID: <472069.c3671667478@nixpkgs.nixlore.dev>
In-Reply-To: <472069@nixpkgs.nixlore.dev>
References: <472069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472069#issuecomment-3671667478
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gods I hate working with this package set. Can we not regenerate it? What I've done in the past is look through all the dependencies of the package I'm using, finding those that aren't shared with any other package, and deleting those. It's more work but its guaranteed not to mess with anything else.

so should i remove the node-packages.nix from the PR? would be an easy fix
