From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etlegacy-unwrapped: cleanup, remove obsolete things, restore `fakeGit`
Date: Tue, 30 Sep 2025 19:24:48 +0000
Message-ID: <445740.c3353505982@nixpkgs.nixlore.dev>
In-Reply-To: <445740@nixpkgs.nixlore.dev>
References: <445740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445740#issuecomment-3353505982
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, everything works so much better, I was missing `hardware.graphics.enable32Bit = true;` !
