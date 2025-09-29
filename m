From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove canonical craft packages
Date: Mon, 29 Sep 2025 08:28:42 +0000
Message-ID: <443998.c3345661682@nixpkgs.nixlore.dev>
In-Reply-To: <443998@nixpkgs.nixlore.dev>
References: <443998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443998#issuecomment-3345661682
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I originally added `catkin-pkg` in for `snapcraft`, and when I grepped through `nixpkgs` I couldn't see any other dependents, so I removed it.

If you'd like to create a PR to add it back in (with you as the maintainer?), I'll happily review/merge.
