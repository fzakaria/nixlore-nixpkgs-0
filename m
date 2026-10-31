From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: patchelf failures caused by 0.19.2
Date: Sat, 31 Oct 2026 12:52:08 +0000
Message-ID: <577387.c6543598567@nixpkgs.nixlore.dev>
In-Reply-To: <577387@nixpkgs.nixlore.dev>
References: <577387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577387#issuecomment-6543598567
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a complicated situation.
> 
> In the meantime I reverted patchelf back to 0.15.2 in the current staging-next cycle (as cross-linked above by GitHub).  Stable 26.11 is to be released in 2-3 weeks for now, which is pretty close for such a core package like patchelf is here.  Let's update the default to 0.19.3 right after the branch-off (in a couple weeks).

Sounds good to me!
