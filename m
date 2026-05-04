From: "kusuriya" <kusuriya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maintainers/maintainer-list.nix: deliberate adversarial content in a high-trust file
Date: Mon, 04 May 2026 21:52:41 +0000
Message-ID: <516544.c4374740683@nixpkgs.nixlore.dev>
In-Reply-To: <516544@nixpkgs.nixlore.dev>
References: <516544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516544#issuecomment-4374740683
X-GitHub-Login: kusuriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > As a user to be fair here the issue I see absent people's feelings on LLMs is a change was made that knowingly breaks a subset of users because the mergers disagree with them. This is a trust issue now because how do I know in the future the maintainers wont disagree with me or hardware I use and introduce something to break it? That trust is pretty core to OSes and package managers.
> 
> EDIT: sorry for the rant, tldr, i dont think there is any need to worry about actually malicious actions from nixpkgs
> 
> I can honestly see where you're coming from, but I think personally we're very far from that. You can still get claude-code and whatever other LLM tooling you want trom nixpkgs and i dont think its going anywhere. (Though i would personally throw it out, luckily things are not up to me to decide.) Removing it would just lead to a nixpkgs fork with said tooling added back, its like banning alcohol, the sale and consumption just moves somewhere else. Dotlambda's renaming is a form of protest, to which they have a right to.
> 
> In the end it comes down to this. I will make a guess you're not a tech bro CEO and situations like this are just putting us "normal" folks at each others throats. In a way even dotlamba's protest is "part of the plan". We're all humans in this and humans have a historical tendency to express their disagreement politely first and then protest when theyre ignored, which is what happened here. And no, software never was and never will be apolitical, its all politics.
> 
> Perhaps the term "politics" isnt even correct here, it conflates politics of governments with whats happening, when people just have opinions and take stances on issuea they believe important. Anyway, im rambling now. In the end, i do hope you understand where this protest was coming from and that no malice was meant toward any specific user of LLMs, as kiara said, dissatisfaction ends up leading to misdirected protests sadly, been the case time and tjme again in history.

I understand but on the other side especially with the tone here and on the approval there is a level of if this was approved what else will be. Dotlambda is entitled to their protest and I wouldn't dare to tell them they are not. But the resulting bits around it with people that have the power to approve things start to make me think what is the next protest, what if its hardware I run, what if its software I use, what if its me. 
We would like to think well if someone did something dumb enough nixpkgs would just fork and go a different way but that's where the trust bit on the OS and package manager comes. It could be part of the change that prevents such actions from easily happening, it not that it would be an easy thing to do to start. The protest itself isn't the problem, its that it made it into the system and the people that added it are cavalier about the denial of service they added to the system.

Thats just my two cents but it does honestly make me think twice now about future updates whether or not that was dotlambda's intent.
