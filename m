From: "gunbux" <gunbux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx-loader: init scx-loader at 1.0.16
Date: Fri, 03 Oct 2025 11:05:26 +0000
Message-ID: <445224.c3365278099@nixpkgs.nixlore.dev>
In-Reply-To: <445224@nixpkgs.nixlore.dev>
References: <445224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445224#issuecomment-3365278099
X-GitHub-Login: gunbux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the delay, but given [sched-ext/scx#2847](https://github.com/sched-ext/scx/issues/2847)
> 
> Should we adopt this at all?

I think given this issue plus discussion on the scx discord, maybe we should put this on hold until the scx_loader is at the stage where we are fairly certain it is secure, beyond just a enum preventing the loader from running any binaries
