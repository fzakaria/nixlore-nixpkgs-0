From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balatro: add official icon
Date: Fri, 23 Jan 2026 09:25:05 +0000
Message-ID: <482912.r3696573165@nixpkgs.nixlore.dev>
In-Reply-To: <482912@nixpkgs.nixlore.dev>
References: <482912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482912#pullrequestreview-3696573165
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the improved icon but I think requiring people who already have this installed to manually intervene when upgrading would be annoying.

I like that app-icon helper you've linked. Do you think we could make a `fetchAppIcon` helper so they'd be able to upgrade without intervention?
