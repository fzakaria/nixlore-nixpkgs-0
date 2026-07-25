From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpz: init at 2.1.1
Date: Sat, 25 Jul 2026 19:24:41 +0000
Message-ID: <545358.c5080238257@nixpkgs.nixlore.dev>
In-Reply-To: <545358@nixpkgs.nixlore.dev>
References: <545358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545358#issuecomment-5080238257
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have any way to check if the resulting `mpz` executable runs?  I played around with `versionCheckHook` and `testers.testVersion`, to no avail.  It's not a requirement, but it's nice to have.
