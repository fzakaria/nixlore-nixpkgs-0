From: "ZainKergaye" <ZainKergaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/isso: add secret file option
Date: Fri, 10 Jul 2026 22:11:33 +0000
Message-ID: <538141.c4939934588@nixpkgs.nixlore.dev>
In-Reply-To: <538141@nixpkgs.nixlore.dev>
References: <538141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538141#issuecomment-4939934588
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PR failures seem to be unrelated to this pull request, especially because there were no problems before I rebased

Seems the failures come from rate limiting, opening and closing should retry the actions. 

Not sure on the `nixpkgs-review` though.
