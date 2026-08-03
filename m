From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grayjay: unvendor and aarch64 support; curl-impersonate[Full]: add support for optional features/init
Date: Mon, 03 Aug 2026 14:22:27 +0000
Message-ID: <545422.c5167610055@nixpkgs.nixlore.dev>
In-Reply-To: <545422@nixpkgs.nixlore.dev>
References: <545422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545422#issuecomment-5167610055
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Give the committers time. They have a gazillion pr's to go through.

I'm aware of this. I'm also aware that _not_ bumping things means they end up falling off comitters' radars and just add to the number of open PRs that end up approved and then go stale. Since this is something I'm actively using, I'll be bumping this 1/wk, which is the most frequently I ever do do. For a typical PR I'd like to have merged and am actively aware of but that I'm not actively using, it'd be once every other week for something I consider very important to once every few months (this includes other peoples' PRs). As a general rule I never depend on unmerged changes, but without this PR Grayjay literally doesn't work on my new daily driver, and since Grayjay is a program I use daily, this is an exception.
