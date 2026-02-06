From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.2.14 -> 6.0.0, switch to Qt6
Date: Fri, 06 Feb 2026 07:07:08 +0000
Message-ID: <487214.c3858435359@nixpkgs.nixlore.dev>
In-Reply-To: <487214@nixpkgs.nixlore.dev>
References: <487214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487214#issuecomment-3858435359
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, if dropping the Qt5 version simplifies Qt maintenance in nixpkgs, let's do that. I was hesitant because Krita 6.0.0 will be really buggy comparing to an average krita release.
Guess we can direct users to the nixpkgs stable channel if they need a more reliable version. And, hopefully, krita 6.0 will be good enough by the time nixpkgs 25.11 is deprecated.
