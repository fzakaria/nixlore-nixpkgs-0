From: "fboundp" <fboundp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s6: s6-log: fatal: unable to iopause: Invalid argument (macOS)
Date: Wed, 17 Jun 2026 13:55:21 +0000
Message-ID: <529958.c4731016096@nixpkgs.nixlore.dev>
In-Reply-To: <529958@nixpkgs.nixlore.dev>
References: <529958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529958#issuecomment-4731016096
X-GitHub-Login: fboundp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what you mean. Top of tree skalibs+s6 does not repro the error, so there’s nothing to bisect in s6.
(When I wrote “locally-built”, I meant I checked out and build skalibs and s6 from upstream independently of nixpkgs.)
