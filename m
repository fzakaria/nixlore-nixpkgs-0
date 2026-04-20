From: "rgoldberg" <rgoldberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] p7zip: adjust to symlink to _7zz
Date: Mon, 20 Apr 2026 22:05:57 +0000
Message-ID: <433137.c4284581641@nixpkgs.nixlore.dev>
In-Reply-To: <433137@nixpkgs.nixlore.dev>
References: <433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433137#issuecomment-4284581641
X-GitHub-Login: rgoldberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac Thanks for the info.

If anything is wrong with how the mas 6.0.1 `.pkg` files are packaged, please let me know & I'll fix them.

If, on the other hand, the extraction problems either went away since mas 2.2.2, or the extraction problems were from your end, not from the mas end, please let me know that the mas 6.0.1 `.pkg` files are valid.

Sorry for any possible inconvenience from potentially bad `.pkg` files; I inherited an existing packaging script, which took some time to investigate & improve since I'd never packaged a `.pkg` before, and had more pressing mas issues before I could clean it up.
