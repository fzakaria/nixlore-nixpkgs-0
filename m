From: "hdgarrood" <hdgarrood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: may not send notifications on macos due to being unsigned
Date: Fri, 24 Jul 2026 13:31:50 +0000
Message-ID: <545211.c5070413268@nixpkgs.nixlore.dev>
In-Reply-To: <545211@nixpkgs.nixlore.dev>
References: <545211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545211#issuecomment-5070413268
X-GitHub-Login: hdgarrood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand wanting to keep nixpkgs as a source build which is unsigned, but in that case is there any way of warning about this in nixpkgs? This was kind of awkward for me to track down and I think it would be nice to warn others if we can.
