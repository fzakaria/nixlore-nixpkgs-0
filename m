From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove most usages of `allowSubstitutes = false` and `preferLocalBuild = true` from the tree
Date: Mon, 12 Jan 2026 07:13:37 +0000
Message-ID: <458878.c3737171912@nixpkgs.nixlore.dev>
In-Reply-To: <458878@nixpkgs.nixlore.dev>
References: <458878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458878#issuecomment-3737171912
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @emilazy and I chatted out-of-band about this, and I'll do the same for `preferLocalBuild` here for completeness.

Could you document the reasons to mostly eliminate `preferLocalBuild = true`? I assume there is a good reason, but I cannot think of it right now.
