From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fix cygwin build
Date: Fri, 05 Dec 2025 16:09:57 +0000
Message-ID: <467538.c3617529386@nixpkgs.nixlore.dev>
In-Reply-To: <467538@nixpkgs.nixlore.dev>
References: <467538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467538#issuecomment-3617529386
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started tracking the dependency PRs in the top comment.  Either this PR can stay for tracking only, or we can use it when it's down to changing `nix` only.  I think it's useful to keep a rebased version of all the changes with the rebuild hacks so we can verify zero rebuilds.
