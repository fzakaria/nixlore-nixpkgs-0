From: "krizSolution" <krizSolution@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Sun, 15 Feb 2026 17:12:34 +0000
Message-ID: <489947.c3904846755@nixpkgs.nixlore.dev>
In-Reply-To: <489947@nixpkgs.nixlore.dev>
References: <489947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489947#issuecomment-3904846755
X-GitHub-Login: krizSolution
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coming from 6.18.6 i was not able to build with or without the patch provided by cmspam. tested with both, open and closed.  same error as pasted in the initial post by jdev082 (vm_flags). keeping the kernel pinned to 6.18.6 i was able to build with latest nvidia drivers (open)
