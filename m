From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aspy-refactor-imports: deduplicate package
Date: Fri, 22 May 2026 13:19:59 +0000
Message-ID: <522958.c4519031432@nixpkgs.nixlore.dev>
In-Reply-To: <522958@nixpkgs.nixlore.dev>
References: <522958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522958#issuecomment-4519031432
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, I think you're right. I considered dropping the package a breaking change (currently restricted), but I guess you can't break something that was already broken.

Followup: https://github.com/NixOS/nixpkgs/pull/523031
