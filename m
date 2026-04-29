From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qalculate-gtk
Date: Wed, 29 Apr 2026 07:38:17 +0000
Message-ID: <514605.c4341744134@nixpkgs.nixlore.dev>
In-Reply-To: <514605@nixpkgs.nixlore.dev>
References: <514605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514605#issuecomment-4341744134
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not even implementation details.

Using `fetchpatch` v.s vendoring a patch is an implementation detail that's worth holding back a PR, sorry.

I'm sorry it came out as if I stole your contribution, it just was easier for me to get this done myself then waiting for you or checking out locally your PR and fixing it. Note that I added your email to mark the changes as `Co-Authored-By` you, see:

- https://github.com/NixOS/nixpkgs/pull/514649/commits
- https://docs.github.com/en/pull-requests/committing-changes-to-your-project/creating-and-editing-commits/creating-a-commit-with-multiple-authors
