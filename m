From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedv: 2.0.1 -> 2.0.2
Date: Mon, 06 Oct 2025 19:02:07 +0000
Message-ID: <448554.c3373427756@nixpkgs.nixlore.dev>
In-Reply-To: <448554@nixpkgs.nixlore.dev>
References: <448554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448554#issuecomment-3373427756
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for taking care of this update. Upstream’s predilection for including external libraries is getting more annoying with every release.

I ran into a CMake‐related build failure for LPCNet when one of my builders was unable to fetch it from the cache. I’ll look into it tomorrow.
