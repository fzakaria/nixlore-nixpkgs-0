From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 26.2.26 -> 26.4.6
Date: Sun, 26 Apr 2026 14:57:53 +0000
Message-ID: <510612.c4322303736@nixpkgs.nixlore.dev>
In-Reply-To: <510612@nixpkgs.nixlore.dev>
References: <510612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510612#issuecomment-4322303736
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only reliable long-term fix I would see would be asking Dan at ShotCut to suffix their beta tags with -beta or -rc so we can add the regex to search for it. Until then ignoredVersions with a hardcoded list of known beta tags is probably the only practical option, but that requires manual intervention every release cycle anyway.

I agree: politely asking Dan or just doing nothing are the best options for now.
