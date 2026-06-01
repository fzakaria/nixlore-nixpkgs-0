From: "mahyarmirrashed" <mahyarmirrashed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onepassword-sdk: add py.typed for PEP 561 compliance
Date: Mon, 01 Jun 2026 04:20:29 +0000
Message-ID: <526222.c4589523020@nixpkgs.nixlore.dev>
In-Reply-To: <526222@nixpkgs.nixlore.dev>
References: <526222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526222#issuecomment-4589523020
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that could be acceptable, but it would be better to submit a PR upstream adding the file, and then applying the commit using `postPatch`.

Agreed, I just have no timeline on when/if they're going to review/merge that PR. Do we have a convention for internal patch release until new beta/version is available upstream with the merged changes?
