From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs31: 31.1-rc1 -> 31.1
Date: Mon, 24 Aug 2026 20:26:30 +0000
Message-ID: <556042.c5400909800@nixpkgs.nixlore.dev>
In-Reply-To: <556042@nixpkgs.nixlore.dev>
References: <556042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556042#issuecomment-5400909800
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition, when bumping `emacs`, it is important to run `nixpkgs-review` to make sure packages depending on it still build.
