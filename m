From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflogs: fix invalid icon cache
Date: Wed, 01 Apr 2026 20:38:22 +0000
Message-ID: <503227.c4172829502@nixpkgs.nixlore.dev>
In-Reply-To: <503227@nixpkgs.nixlore.dev>
References: <503227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503227#issuecomment-4172829502
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't had this problem – out of interest, do you have fflogs installed at the system level (i.e. NixOS `environment.systemPackages`, not home-manager `home.packages` or such)?

This looks like a fine solution to me.
