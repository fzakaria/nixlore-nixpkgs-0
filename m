From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sentry-cli: 2.58.2 -> 3.4.1
Date: Wed, 06 May 2026 07:07:12 +0000
Message-ID: <517154.c4385838502@nixpkgs.nixlore.dev>
In-Reply-To: <517154@nixpkgs.nixlore.dev>
References: <517154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517154#issuecomment-4385838502
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like not updating since 2.58.2 may have been intentional, since the license changed in 2.58.3: https://github.com/getsentry/sentry-cli/commit/3ed4ada174945c83702350ceb83944651f1d8ff2

So this should at least update the license metadata.
