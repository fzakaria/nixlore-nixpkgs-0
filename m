From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daed: 1.0.0 -> 1.27.0, add nixos module and test
Date: Sat, 11 Jul 2026 22:48:16 +0000
Message-ID: <510895.c4949041832@nixpkgs.nixlore.dev>
In-Reply-To: <510895@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895#issuecomment-4949041832
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the licensing hasn't been resolved yet, can we split the package update commit to a new PR?
Since the current `daed` relies uses `pnpm_9`, it's marked as insecure on both unstable and 26.05.
