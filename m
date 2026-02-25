From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3: splices do not compose correctly
Date: Wed, 25 Feb 2026 18:49:17 +0000
Message-ID: <476822.c3961292790@nixpkgs.nixlore.dev>
In-Reply-To: <476822@nixpkgs.nixlore.dev>
References: <476822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476822#issuecomment-3961292790
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhelmot what you are reporting seems like a slightly different issue, that was supposed to be fixed here:

- https://github.com/NixOS/nixpkgs/pull/482866

Which has reached branch `master` just a day or two ago here:

- https://github.com/NixOS/nixpkgs/pull/488406

For this specific issue, you can follow:

- https://github.com/NixOS/nixpkgs/issues/482970
