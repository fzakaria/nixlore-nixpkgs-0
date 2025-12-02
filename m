From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.beets: allow to override passthru
Date: Tue, 02 Dec 2025 17:11:19 +0000
Message-ID: <467091.c3603124714@nixpkgs.nixlore.dev>
In-Reply-To: <467091@nixpkgs.nixlore.dev>
References: <467091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467091#issuecomment-3603124714
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not so sure whether we want people to override use `passthru` for defining new plugin options, since I'd consider that to be internal.
> 
> What's the actual thing that motivated you to address this?

See the example `diff` in the top level comment.
