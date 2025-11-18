From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Tue, 18 Nov 2025 20:55:17 +0000
Message-ID: <461884.c3549512531@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3549512531
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @pyrox0  that significantly simplifies things.

I have a pull request that just changes that setting. Since GitHub (git ops) is currently down, I cannot push my pull request right now, so that will have to wait till tomorrow.
