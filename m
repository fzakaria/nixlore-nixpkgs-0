From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2025.12.12 -> 2026.1.0
Date: Thu, 08 Jan 2026 08:26:52 +0000
Message-ID: <477799.r3638335711@nixpkgs.nixlore.dev>
In-Reply-To: <477799@nixpkgs.nixlore.dev>
References: <477799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477799#pullrequestreview-3638335711
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

failing test is related to usage - 2.11.0 is required, but in nixpkgs we have 2.8.0.
For some reason, auto-pr was not created recently:
> No auto update branch exists
> There might already be an open PR for this update:
> - nordvpn: init at 4.3.1
>  URL "https://api.github.com/repos/NixOS/nixpkgs/issues/406725"

I'll create a PR manually.

Reviewed-by: konradmalik <konradmalik@users.noreply.github.com>
