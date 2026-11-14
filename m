From: "font44" <font44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ersatztv-next: init at 0.2.4; ersatztv: 26.11.3 -> 26.11.6, fix default Next engine
Date: Sat, 14 Nov 2026 18:56:20 +0000
Message-ID: <581614.c6882592218@nixpkgs.nixlore.dev>
In-Reply-To: <581614@nixpkgs.nixlore.dev>
References: <581614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581614#issuecomment-6882592218
X-GitHub-Login: font44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambroisie I see you've reviewed some ErsatzTV related PRs before, so wondering if you'd be able to review this one too?

The upstream package has deprecated their legacy engine and any upgrades to ErsatzTV here (in nixpkgs) will require the changes I made in this PR.

Also, the PR changes have been working fine for couple of weeks in my homelab (so tested there).
