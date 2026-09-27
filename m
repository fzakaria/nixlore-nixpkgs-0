From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.Gifcurry: 3.0.0.1 -> 6.0.1.0, unbroken
Date: Sun, 27 Sep 2026 10:36:43 +0000
Message-ID: <488237.c5855090121@nixpkgs.nixlore.dev>
In-Reply-To: <488237@nixpkgs.nixlore.dev>
References: <488237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488237#issuecomment-5855090121
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm inclined to reject this outright, given that the 6.0.1.0 release is 6 years old at this point, so we're going to have to keep patching this. I believe this has likely never worked properly in Nixpkgs, so I don't really see an argument for keeping this working and I'd treat it as abandoned software (until a credible fork that actually can keep this maintained and updated appears).
