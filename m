From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.numpy: SIGILL without SSE4.2
Date: Mon, 09 Mar 2026 17:42:20 +0000
Message-ID: <496822.c4025605557@nixpkgs.nixlore.dev>
In-Reply-To: <496822@nixpkgs.nixlore.dev>
References: <496822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496822#issuecomment-4025605557
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend to ask them on their bug tracker. They seem to care about this new feature, as the change log of the last patch release from a few hours ago seem to modify a certain details of this subject:

- https://github.com/numpy/numpy/pull/30877
