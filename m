From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildEnv: use structured attributes and support `<pkg>.overrideAttrs`
Date: Sat, 06 Dec 2025 05:01:59 +0000
Message-ID: <434815.c3619496835@nixpkgs.nixlore.dev>
In-Reply-To: <434815@nixpkgs.nixlore.dev>
References: <434815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434815#issuecomment-3619496835
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just want to say I really really appreciate your work on moving things towards `extendMkDerivation`. I absolutely love `lib.extendMkDerivation`, and use it all the time, and I love it when it is used in underlying implementations rather than ad-hoc. Definitely one of the favorite additions to Nixpkgs recently.
