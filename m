From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: disable static output on windows
Date: Sun, 15 Feb 2026 09:27:30 +0000
Message-ID: <490607.c3903947912@nixpkgs.nixlore.dev>
In-Reply-To: <490607@nixpkgs.nixlore.dev>
References: <490607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490607#issuecomment-3903947912
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess that's a good workaround until the next `staging` cycle, but for the long run I'd suggest:

- https://github.com/NixOS/nixpkgs/pull/490608
