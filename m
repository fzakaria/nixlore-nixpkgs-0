From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Thu, 24 Sep 2026 13:40:13 +0000
Message-ID: <541813.c5815237323@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5815237323
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@skiinganchor @staticdev I've created https://github.com/NixOS/nixpkgs/pull/566514. TBH I'm not sure I have the energy to post weekly in the review requests to try to get this one through again.
Also I'm not 100% sure it's a good idea to backport it since it is breaking changes for how plugins work in 26.05. If y'all think it's the right thing to do, I'll ask you to shepherd it through.

This PR's journey (as well as many others that I've had like it) has me second-thinking contributing to nixpkgs at all, I may stop contributing and just do my own flakes.
