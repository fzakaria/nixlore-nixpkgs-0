From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Contracts for file backups
Date: Sun, 24 May 2026 06:24:12 +0000
Message-ID: <522054.c4527597767@nixpkgs.nixlore.dev>
In-Reply-To: <522054@nixpkgs.nixlore.dev>
References: <522054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054#issuecomment-4527597767
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For #506343 what the plan for that PR now with this?

I wouldn't say it's a _start_. That PR's goal is to take the concepts as far as possible, so we could answer any potential questions about interoperability with other concepts like modular services, or about how this "options machinery" (cf.
PR description) could look like. It wouldn't ever get merged as-is, but we might one day cherry-pick ideas.

You could see the current PR as step 1 cherry-picked from #506343.
