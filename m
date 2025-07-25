From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl: infinite recursion when used in an overlay
Date: Fri, 25 Jul 2025 15:01:12 +0000
Message-ID: <428266.c3118377180@nixpkgs.nixlore.dev>
In-Reply-To: <428266@nixpkgs.nixlore.dev>
References: <428266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428266#issuecomment-3118377180
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No suggestion on a fix as I haven't dug into it, but laziness isn't relevant here. Also, you don't want to use nixpkgs `master`, use `nixpkgs-unstable` or such.
