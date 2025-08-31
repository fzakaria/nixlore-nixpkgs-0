From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyguard: 1.13.0 -> 1.14.1
Date: Sun, 31 Aug 2025 08:23:13 +0000
Message-ID: <438829.c3239911104@nixpkgs.nixlore.dev>
In-Reply-To: <438829@nixpkgs.nixlore.dev>
References: <438829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438829#issuecomment-3239911104
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I'd like some comments on 33525ac72b7a230442f388207ecf45a719794935
The program wasnt rendering and spitting out errors when I first tried to run it, so it was a fairly simple fix, but what concerns me is how did no one else fix it before me? Really leads me to suspect it was that was for some unintuitive reason.
