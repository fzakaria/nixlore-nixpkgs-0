From: "albe2669" <albe2669@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains: 2025.2.2 -> 2025.3
Date: Fri, 21 Nov 2025 08:23:29 +0000
Message-ID: <460906.c3561939702@nixpkgs.nixlore.dev>
In-Reply-To: <460906@nixpkgs.nixlore.dev>
References: <460906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460906#issuecomment-3561939702
X-GitHub-Login: albe2669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks existing configs as it renames Github Copilot from `github-copilot` to `github-copilot--your-ai-pair-programmer`. Is this on purpose?
We should at least remember to update the [wiki](https://nixos.wiki/wiki/Jetbrains_Tools) when it hits the release channel.
