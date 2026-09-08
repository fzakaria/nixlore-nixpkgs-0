From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lakeFS vulnerable to stored XSS in rendered markdown previews via raw HTML
Date: Tue, 08 Sep 2026 22:48:03 +0000
Message-ID: <551115.c5592937710@nixpkgs.nixlore.dev>
In-Reply-To: <551115@nixpkgs.nixlore.dev>
References: <551115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551115#issuecomment-5592937710
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `lakefs` 1.81.1 and the latest bumps are to 1.86.0 by 34825c643878 on master and 1.83.0 by 11d90917a8d6 on release-26.05, both in the channels now, so closing this. reopen if i've missed something
