From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmail-desktop: 1.4.0 -> 1.7.0 (linux), 1.7.1 (darwin)
Date: Mon, 07 Sep 2026 01:46:21 +0000
Message-ID: <544808.c5563852740@nixpkgs.nixlore.dev>
In-Reply-To: <544808@nixpkgs.nixlore.dev>
References: <544808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544808#issuecomment-5563852740
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @supermarin Weird, I just checked it again and it builds and runs correctly on my machine.
> > ...
> > Oh, I see what you mean since you are using nix shell.
> 
> Hmm, how were you testing this? Not sure if it's picking up your system wide install. Recommend trying it on a minimal VM.

Yeah, I'm pretty sure that is the case. I'm definitely setting up a VM just for tests with a minimal environment/isolation. Thanks!
