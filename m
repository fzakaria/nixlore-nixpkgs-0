From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] ente-desktop: 1.7.11 -> 1.7.14
Date: Tue, 30 Sep 2025 06:52:43 +0000
Message-ID: <447316.c3350238823@nixpkgs.nixlore.dev>
In-Reply-To: <447316@nixpkgs.nixlore.dev>
References: <447316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447316#issuecomment-3350238823
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yuyuyureka I was very confused by your comment. 

Yeah im aware there is a difference, like probably most people would be, but im not familiar with the history of the package or the package itself, like i mentioned above. So i dont know if it was already broken for a long time, or if this backport broke it. 

Seems like you know more about that than i do: https://github.com/NixOS/nixpkgs/pull/427695#issuecomment-3141174213

So assuming this is known and accepted as is, i dont really understand what the comment you send is supposed to tell me or others, seems pretty irrelevant to the comment i wrote and this discussion, unless im misunderstanding something.

Sorry in advance if im just misunderstanding, i dont mean to start anything, but without more context for the intention behind it, the only way i can read that comment in my head and actually make the words mean something, is as a snarky response to me trying to offer a bit of help. Could just be that text is text and im misunderstanding, or that im too tired to come up with another way to interpret it, or literally anything else.

Sidenote: Shouldnt the build be fixed or if not possible the support for darwin be removed? Not sure what the policy on that kind of stuff is. I know marking something as broken is a thing, but im unsure if thats usable for a platform or just the entire package as a whole. 
Either way, not my place to decide and not my place to consider either honestly. I just saw this backport, saw it had no build log for all available platforms, so i wanted to help by providing one.
