From: "Go08er" <Go08er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: remove
Date: Sat, 12 Sep 2026 05:45:04 +0000
Message-ID: <562012.c5643928838@nixpkgs.nixlore.dev>
In-Reply-To: <562012@nixpkgs.nixlore.dev>
References: <562012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562012#issuecomment-5643928838
X-GitHub-Login: Go08er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @eljamm @Atemu — you've kept `linux_xanmod` current with hand-rolled updates,
> > which is roughly what zen needs. Would either of you be willing to co-maintain
> > it, or know someone who might be?
> 
> IMO, the best maintainers of a piece of software are the ones who actually use it. That's how Xanmod stayed up-to-date all this time. Although, a huge thanks must also go out to the Kernel team (especially Alyssa and zowoq), who's been merging updates in a timely manner, and without which none of this would be possible.
> 
> Therefore, if the current maintainers are no longer interested, or no one else steps up, I wouldn't mind bumping Zen myself. That said, since I don't use it, I can't guarantee great support for every situation.
> 
> But from your message @Go08er, it seems that you do care about Zen and maybe even use it. If so, would you like to have a go at maintaining it?

I'm inexperienced in the Nix GitHub. (And Git in general. Most of the stuff I do is GPT assisted...) I do not believe that I have the capability to take such a thing on. Though there was the time around kernel 6.19 where I did prevent Linux Zen 6.19.5 from merging into stable By warning the maintainers about a severe boot regression. Generally Linux Zen behaves very similarly in terms of regressions to Vanilla Linux.
