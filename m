From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] ente-desktop: 1.7.11 -> 1.7.14
Date: Tue, 30 Sep 2025 07:32:30 +0000
Message-ID: <447316.c3350397550@nixpkgs.nixlore.dev>
In-Reply-To: <447316@nixpkgs.nixlore.dev>
References: <447316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447316#issuecomment-3350397550
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me re-phrase it: Could you please test if the previous version of this package does or doesn't build on darwin?

If the version without/before this PR does build, there is something wrong being introduced in this PR and it should be fixed before the PR is merged.

If it doesn't build, there is still something wrong but it doesn't have anything to do with this PR and shouldn't block it.
