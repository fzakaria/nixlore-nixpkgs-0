From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iroh: Split into multiple packages
Date: Wed, 22 Oct 2025 17:36:40 +0000
Message-ID: <454240.c3433467903@nixpkgs.nixlore.dev>
In-Reply-To: <454240@nixpkgs.nixlore.dev>
References: <454240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454240#issuecomment-3433467903
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spoonfed the exact code to write to fix the CI, but :shrug: 

(Except for the `throw`, but that's just copy-pasting within `aliases.nix`. And not including the `throw` is not fair to anyone who uses the package and doesn't know how to fix the error of `iroh` missing.)
