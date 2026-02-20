From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.27.1 -> 0.28.0
Date: Fri, 20 Feb 2026 09:33:19 +0000
Message-ID: <492298.c3932664266@nixpkgs.nixlore.dev>
In-Reply-To: <492298@nixpkgs.nixlore.dev>
References: <492298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492298#issuecomment-3932664266
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't immediately see any crash issues on their issue tracker. Given that the stracktrace mentions mozjs this might be due to their very strict requirements on the spidermonkey version (needs to be the same minor/patch version). I'll take a look tomorrow.
