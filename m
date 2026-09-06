From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.sysrootCompiler: use __structuredAttrs instead of passAsFile
Date: Sun, 06 Sep 2026 07:03:49 +0000
Message-ID: <556584.c5557623248@nixpkgs.nixlore.dev>
In-Reply-To: <556584@nixpkgs.nixlore.dev>
References: <556584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556584#issuecomment-5557623248
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried to run nixpkgs-review but I've been stuck on aotriton, no progress in install after 3 hours - is that normal?

takes 5ever to run over a hundred thousand python jobs (in install because their cmakefiles are messed up, if you build and install it does it twice.)

looks good, review run kicked off and will take a long while.
