From: "lunar-seal" <lunar-seal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Wed, 12 Aug 2026 19:56:35 +0000
Message-ID: <548099.c5272117496@nixpkgs.nixlore.dev>
In-Reply-To: <548099@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#issuecomment-5272117496
X-GitHub-Login: lunar-seal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually building for darwin is still failing, as compiling some swift for notification support is now required. I'm looking into it, but help is appreciated there. 
Worst case, we drop darwin for now.
