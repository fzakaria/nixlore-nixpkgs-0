From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hatchling: 1.31.0 -> 1.32.0
Date: Fri, 04 Sep 2026 12:35:35 +0000
Message-ID: <554653.c5540506318@nixpkgs.nixlore.dev>
In-Reply-To: <554653@nixpkgs.nixlore.dev>
References: <554653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554653#issuecomment-5540506318
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that's pretty clear. I knew about `overrideAttrs`, but I thought the rules on `overridePythonAttrs` were different because overriding Python packages is different anyway. LGTM then, but I'll run a nixpkgs-review on some things when my build machine is available again.
