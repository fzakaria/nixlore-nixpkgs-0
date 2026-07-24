From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smfh: 1.6 -> 1.7
Date: Fri, 24 Jul 2026 11:36:12 +0000
Message-ID: <545118.c5069394773@nixpkgs.nixlore.dev>
In-Reply-To: <545118@nixpkgs.nixlore.dev>
References: <545118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545118#issuecomment-5069394773
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI is green now, probably someone ran the failed job again. Yes, until we get the new version of the tool in unstable and update the ci pin file, we have to run the job again or reopen a failed PR. I don't think we should skip CI in these cases though. 

---

Since CI is green as I write it and the package maintainer requested the merge via the bot before, I will put the patch into the queue. (I have not assessed the package update myself.)
