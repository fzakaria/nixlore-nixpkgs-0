From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: don't pull qtbase into cross-compiled builds
Date: Sat, 07 Feb 2026 18:09:38 +0000
Message-ID: <487060.c3865016973@nixpkgs.nixlore.dev>
In-Reply-To: <487060@nixpkgs.nixlore.dev>
References: <487060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487060#issuecomment-3865016973
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a general advice on how to deal with these kind of situation. What I did now was done with `gh` and I dropped the commits with `git rebase --interactive`.
