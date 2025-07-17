From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scipy: fix build by disabling a test
Date: Thu, 17 Jul 2025 13:04:53 +0000
Message-ID: <425900.c3084002284@nixpkgs.nixlore.dev>
In-Reply-To: <425900@nixpkgs.nixlore.dev>
References: <425900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425900#issuecomment-3084002284
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feel free to disable numpy on 3.10 (and older).

OK I see. Maybe the word 'also' could have helped here :). I also was a confused because exactly this was already happening on:

- https://github.com/NixOS/nixpkgs/pull/425967

I get from this that you approve this change here?
