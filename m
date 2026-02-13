From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Fri, 13 Feb 2026 14:43:57 +0000
Message-ID: <489947.c3897596413@nixpkgs.nixlore.dev>
In-Reply-To: <489947@nixpkgs.nixlore.dev>
References: <489947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489947#issuecomment-3897596413
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the patch supposed to work for non-open drivers as well? If yes, I should update my pr, since it only targets open drivers.

No, I made a mistake and edited the wrong configuration when testing. My apologies. As far as I can tell, it's only for the open driver.
