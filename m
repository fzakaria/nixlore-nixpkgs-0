From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-server: 2.57.1598 -> 2.62.1641
Date: Mon, 09 Mar 2026 15:18:14 +0000
Message-ID: <485304.c4024516126@nixpkgs.nixlore.dev>
In-Reply-To: <485304@nixpkgs.nixlore.dev>
References: <485304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485304#issuecomment-4024516126
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Yethal The PR title and the commit are incorrect (i.e., 2.57.1598 is wrong), so this PR can't be merged as is.

Also FYI:
I wrote an auto update script that the bot runs. As a maintainer of this package (but not  a nixpkgs committer), I can merge them. In my experience that is the fastest way to get these roon-server updates through. You can see that I have used this method to merge 2 roon-server updates since you opened this original PR and been waiting for a committer to notice it.

Soon the bot should run and notice the new 2.62 version and I'll approve it.
