From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: check box for existing PRs
Date: Sat, 26 Sep 2026 23:46:04 +0000
Message-ID: <551515.c5851010991@nixpkgs.nixlore.dev>
In-Reply-To: <551515@nixpkgs.nixlore.dev>
References: <551515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551515#issuecomment-5851010991
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I concur that a checklist item is a bit much. I don't think there is a project on GitHub that wouldn't expect you to search for duplicates :see_no_evil:

But https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests might be a place. It's already a checklist item to have looked at that. So adding something along the lines of "Your first step should be to search for existing PRs which try to do the same. If so please review that instead of creating your own" could make sense.

Personally i also try to look out for duplicates shortly before and after opening because with the high throughout in nixpkgs it's actually rather common for PRs (especially rather trivial ones) to land minutes or seconds apart :sweat_smile:
