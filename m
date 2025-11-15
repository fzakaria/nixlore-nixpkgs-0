From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnomeExtensions: GIRepository fixes
Date: Sat, 15 Nov 2025 16:57:05 +0000
Message-ID: <461784.r3468210646@nixpkgs.nixlore.dev>
In-Reply-To: <461784@nixpkgs.nixlore.dev>
References: <461784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461784#pullrequestreview-3468210646
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking care of this! How did you figure out this is needed? The extensions didn't work without `dup_default()`?
