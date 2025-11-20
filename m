From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnomeExtensions: GIRepository fixes
Date: Thu, 20 Nov 2025 15:49:58 +0000
Message-ID: <461784.c3558775251@nixpkgs.nixlore.dev>
In-Reply-To: <461784@nixpkgs.nixlore.dev>
References: <461784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461784#issuecomment-3558775251
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, my bad. I forgot that I overrided `gnomeExtensions.todotxt` according to https://github.com/NixOS/nixpkgs/pull/350152. Just dropped the override and the extension works as expected.
