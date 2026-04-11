From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcl.tclRequiresCheckHook: make compatible with structuredAttrs
Date: Sat, 11 Apr 2026 11:00:03 +0000
Message-ID: <508285.c4229308278@nixpkgs.nixlore.dev>
In-Reply-To: <508285@nixpkgs.nixlore.dev>
References: <508285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508285#issuecomment-4229308278
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I assumed somehow it would be possible to reasonably parse the json but I would never have found that solution!
I think it's well enough explained and if this prevents any potential future issues I think it's worth it. Will do a quick test on my `structuredAttrsByDefault` branch.
