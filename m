From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: install only limited node dependencies
Date: Fri, 23 Jan 2026 14:08:49 +0000
Message-ID: <483037.c3790424863@nixpkgs.nixlore.dev>
In-Reply-To: <483037@nixpkgs.nixlore.dev>
References: <483037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483037#issuecomment-3790424863
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we can even add the `--production` flag, which skips the dev dependencies.

I did try that initially and opencode failed to build, although it might be possible to fix the reason for the failure, I didn't investigate
