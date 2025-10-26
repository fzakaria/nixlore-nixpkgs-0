From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxKernel.kernels.linux_rt_{}: sha256 -> hash
Date: Sun, 26 Oct 2025 15:28:14 +0000
Message-ID: <453871.c3448630202@nixpkgs.nixlore.dev>
In-Reply-To: <453871@nixpkgs.nixlore.dev>
References: <453871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453871#issuecomment-3448630202
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(better rewording)

> Is there a reason to use users.noreply.github.com instead of empty when the point is that nobody should use the email anyway?...

Weird for you to think `nobody should use the email`. Traditionally, the reason for that is exactly to receive mail about the commits, and that commits themselves are somewhat formatted like email. But for using `noreply`? The reason is exactly to associate the commits with your account ("associate" meaning "one can click on the commit author name and visit their profile") without showing your real email.

> > I'm worried about a completely empty email address confusing things.
> 
> like... would not replying to emails sent to me, not be more confusing?

I think we meant problems with Github not recognizing the commit correctly. Welp, Github must be mature enough to handle these properly, but still, email is an important and functional part of Git commit schema.

And the first reply of mine covers your paragraph 3 as well
