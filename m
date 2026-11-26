From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fireperf: init at 0.4.0
Date: Thu, 26 Nov 2026 01:35:40 +0000
Message-ID: <593361.c7179928718@nixpkgs.nixlore.dev>
In-Reply-To: <593361@nixpkgs.nixlore.dev>
References: <593361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593361#issuecomment-7179928718
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, @coolcuber! I made both changes you requested (and caught an issue because of `strictDeps = true;`!). I also confirmed that its builds on aarch64-linux.
