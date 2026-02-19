From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Thu, 19 Feb 2026 11:20:41 +0000
Message-ID: <449939.c3926600495@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3926600495
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took a bit longer than I expected, but I can now confirm: 6.19 is booting successfully here as well!

Thanks to everyone involved for providing infos and testing. I wasn't really sure if we'd ever be able to go past 6.12 without getting newer hardware. Like our stuff was exotic enough for someone going "nah, we're not going to support that thing anymore".  

I'll keep this thread open for another week, just in case someone is having different results. 

Btw, it would be interesting to test 6.17 again now, to see if it's working now due to a kernel fix. A previously broken kernel working now would point to a fix in nixos. If someone is curious to figure that out.
