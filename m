From: "illia-bobyr" <illia-bobyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: 3.21.1 -> 3.22.0
Date: Tue, 05 May 2026 06:16:06 +0000
Message-ID: <513328.c4376929306@nixpkgs.nixlore.dev>
In-Reply-To: <513328@nixpkgs.nixlore.dev>
References: <513328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513328#issuecomment-4376929306
X-GitHub-Login: illia-bobyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me also looks good and seems to work well. Thanks for picking this up! When I looked a while ago I didn't notice the change with the plugins so I thought they still needed to get up-to-date, so didn't work on updating it further (and then it fell of my radar).

Same here.  I've tried building it a while ago and thought that the plugins would require a Qt5 to Qt6 migration.
Got some free time about a week ago and thought, I'll give it a try.
While trying to understand the change history accidentally found the merge commit.

It seems that `novomesk` is one of the nomacs contributors, but they probably didn't have the time to update the NixOS port.
