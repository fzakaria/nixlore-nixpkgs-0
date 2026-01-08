From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corretto25: init at 25.0.1.9.1
Date: Thu, 08 Jan 2026 08:47:32 +0000
Message-ID: <472392.c3722837931@nixpkgs.nixlore.dev>
In-Reply-To: <472392@nixpkgs.nixlore.dev>
References: <472392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472392#issuecomment-3722837931
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a good argument for having corretto packaged in the first place? Are there advantages over upstream OpenJDK? I think it would be good to reduce our number of JDKs in the long term, rather than increasing it.

This topic has been discussed in the past. I have commented on this [here](https://github.com/NixOS/nixpkgs/pull/344544#issuecomment-2375841245) (see also my comment just below that one) and [here](https://github.com/NixOS/nixpkgs/issues/313208#issuecomment-2467473454).

I am the maintainer of the corretto package and have contiguously [maintained it for >3 years now](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+author%3Arollf+corretto).
