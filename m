From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.devpi-web: 5.0.1 -> 5.0.2
Date: Thu, 26 Mar 2026 17:38:21 +0000
Message-ID: <501458.c4136894381@nixpkgs.nixlore.dev>
In-Reply-To: <501458@nixpkgs.nixlore.dev>
References: <501458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501458#issuecomment-4136894381
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @NickCao want me to do something more? If not, can we get this and #501471 merged?
> 
> Is the disabled test just due to sandbox or still reproducible without the sandbox?

@NickCao it's the sandbox. I've looked at the error and the upstream source, then tested it with sandbox relaxed and off.
