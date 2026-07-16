From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sage
Date: Thu, 16 Jul 2026 10:14:15 +0000
Message-ID: <541414.c4990692922@nixpkgs.nixlore.dev>
In-Reply-To: <541414@nixpkgs.nixlore.dev>
References: <541414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541414#issuecomment-4990692922
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The remaining test failures are fixed in the next versions of SciPy (https://github.com/scipy/scipy/issues/25471) and IPython (https://github.com/ipython/ipython/pull/15314), so I feel comfortable working around those test failures for now. Will submit a patch later today.
