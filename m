From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3.pkgs.pyrate-limiter: 3.9.0 -> 4.0.2
Date: Thu, 26 Feb 2026 18:07:49 +0000
Message-ID: <488256.c3968308895@nixpkgs.nixlore.dev>
In-Reply-To: <488256@nixpkgs.nixlore.dev>
References: <488256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488256#issuecomment-3968308895
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pretty ready now. I'm not sure beets works, because it fails to build due to a dependency's dependency failing. The rest of the direct dependencies of pyrate-limiter variants at least compile. Next step is to post a nixpkgs-review report.
