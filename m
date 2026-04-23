From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] various: remove duplicated `v` prefix in changelog url
Date: Thu, 23 Apr 2026 13:41:07 +0000
Message-ID: <512551.r4162902710@nixpkgs.nixlore.dev>
In-Reply-To: <512551@nixpkgs.nixlore.dev>
References: <512551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512551#pullrequestreview-4162902710
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I guess this is good - ran the published script locally and it detected issues with all of these changelogs. It'd be nice though to use this motivation to also check that all changelogs in Nixpkgs are valid - not only those with a `vv` prefix. Of course though this can be done in a separate PR.

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
