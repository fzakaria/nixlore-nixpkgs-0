From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: refactor withPackages test and add more tests
Date: Sun, 26 Jul 2026 22:20:54 +0000
Message-ID: <544747.c5085671563@nixpkgs.nixlore.dev>
In-Reply-To: <544747@nixpkgs.nixlore.dev>
References: <544747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544747#issuecomment-5085671563
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before using `dtach`, I tried to use server-mode Emacs but failed.  I just tried again and `dtach` indeed can be replaced by server-mode Emacs.  (Guess I did not try hard enough😅)

Now `dtach` has been replaced by server-mode Emacs and the code looks simpler.
