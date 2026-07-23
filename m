From: "Quincunx271" <Quincunx271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/borgbackup: long-running backups time out, leaving the repo in a bad state
Date: Thu, 23 Jul 2026 03:10:59 +0000
Message-ID: <544395.c5053885972@nixpkgs.nixlore.dev>
In-Reply-To: <544395@nixpkgs.nixlore.dev>
References: <544395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544395#issuecomment-5053885972
X-GitHub-Login: Quincunx271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't reproduce it with a basic backup configuration. I'll withdraw this for now and remove it from my config as well, until I have something more concrete to show for the problem. I believe it was actually something mixed with automounts that caused the issue.
