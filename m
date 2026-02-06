From: "xNefas" <xNefas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantframe: 1.5.9 -> 1.6.12
Date: Fri, 06 Feb 2026 09:03:28 +0000
Message-ID: <484972.c3858930499@nixpkgs.nixlore.dev>
In-Reply-To: <484972@nixpkgs.nixlore.dev>
References: <484972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484972#issuecomment-3858930499
X-GitHub-Login: xNefas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Installing gst_all_1.gst-plugins-base, gst_all_1.gst-plugins-good and gst_all_1.gstreamer did not solve the issue
> 
> Worked fine for me...

Could you please describe the steps you took to make the aforementioned feature work?

I mentioned that I "installed" those packages, but didn't have the time when testing this PR with nixpkgs-review to actually install them system-wide, and simply used a temporary shell.
I've got much more to learn about Nix, so if there's any sort of nuance or detail in which nixpkgs-review omits temporary shell packages or similar behaviour, let me know :)
