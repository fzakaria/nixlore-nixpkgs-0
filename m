From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdrive: init at 4.0.4
Date: Sat, 24 Oct 2026 12:06:11 +0000
Message-ID: <536261.c6383997427@nixpkgs.nixlore.dev>
In-Reply-To: <536261@nixpkgs.nixlore.dev>
References: <536261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536261#issuecomment-6383997427
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, I've got caught up in a lot of other things.

Indeed due to upstream changes, most of our "fixes" are not needed anymore.

@SuperSandro2000 Do you want us to handle the log4cplus move from make to cmake *before* merging this? I'm not sure I'll have enough time on hand to handle this soon, and when I looked at it the move raised some questions/concerns which I'm not sure who to address them to.
