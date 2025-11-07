From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Fri, 07 Nov 2025 11:44:04 +0000
Message-ID: <459416.r3433068191@nixpkgs.nixlore.dev>
In-Reply-To: <459416@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#pullrequestreview-3433068191
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code looks nice running on my Mk1 eyeballs, I did notice your directory and file names don't follow Nixpkgs convention to use kebab-case? (No idea where there that is, if at all, documented. Seems to be the convention inside `pkgs/build-support`.)
