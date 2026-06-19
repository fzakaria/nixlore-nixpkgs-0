From: "shibahex" <shibahex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: override glew to disable EGL fixing build failure
Date: Fri, 19 Jun 2026 23:06:21 +0000
Message-ID: <530692.c4755365910@nixpkgs.nixlore.dev>
In-Reply-To: <530692@nixpkgs.nixlore.dev>
References: <530692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530692#issuecomment-4755365910
X-GitHub-Login: shibahex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same here. It is a bit frustrating as to just how long such a simple fix takes to be merged

(sorry if off-topic)

yea, unfortunately ive been setting up alot of local packages and fixes (or just using flatpak) due to packages breaking, PRs not being merged, package maintainers not responding and whatever. Which most of the time in my experience its not the lack of effort it takes to fix and add packages, but waiting for the PR to mature and get fixed or in this case for it to be merged. For example theres a program I use thats not in nixpkgs, and the PR for it is stale and the author didn't fix or look at the PRs I made in his fork, and on top of that its hasn't been merged in 3 weeks so It seems opening another PR for the same package is the only option to get it merged.

Atleast theres always a group of issues and unmerged PRs that help resolve these issues, that I can just put in my config. As this one is a great PR that fixes RPCS3 and you just have to surf PRs sometimes, Ill still take these minor inconveniences and its still worth having the Nix structure and system rather than not having it in my experience with the benefits of stability (when it compiles succesfully) and security (reviewing process).
