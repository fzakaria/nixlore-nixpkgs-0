From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp2: drop
Date: Mon, 24 Aug 2026 23:25:41 +0000
Message-ID: <552743.c5402843137@nixpkgs.nixlore.dev>
In-Reply-To: <552743@nixpkgs.nixlore.dev>
References: <552743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552743#issuecomment-5402843137
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought gimp3 was supposed to work on darwin before we drop gimp2 as assumed in #411189

Yes, but considering we are removing gtk2 now, we should get rid of gimp2 before it becomes a blocker on further progress.
