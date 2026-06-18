From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Thu, 18 Jun 2026 15:01:17 +0000
Message-ID: <524127.c4743274885@nixpkgs.nixlore.dev>
In-Reply-To: <524127@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#issuecomment-4743274885
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @l0b0 should I add the option to add cups options (`-o x=y`) to classes?

I'm not familiar enough with CUPS to tell whether this would be useful. In very general terms, unless you already need this, or someone points out that they would need this for the feature to be useful, I'd rather start with the current, simpler, solution.
