From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: 2.54.0 -> 2.55.0
Date: Fri, 10 Jul 2026 18:34:07 +0000
Message-ID: <537119.c4938387746@nixpkgs.nixlore.dev>
In-Reply-To: <537119@nixpkgs.nixlore.dev>
References: <537119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537119#issuecomment-4938387746
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From playing around with `nix-shell` and `nix develop`, I'm now pretty sure the failures are to do with how we're doing the build, so not likely something the upstream Git project would be interested in helping with until/unless we can characterise what's causing the failures.  I'm working on that...
