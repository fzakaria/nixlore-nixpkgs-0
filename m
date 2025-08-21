From: "tris203" <tris203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roslyn-ls: pin net8/9 versions
Date: Thu, 21 Aug 2025 15:48:13 +0000
Message-ID: <435341.c3211171324@nixpkgs.nixlore.dev>
In-Reply-To: <435341@nixpkgs.nixlore.dev>
References: <435341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435341#issuecomment-3211171324
X-GitHub-Login: tris203
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > EDIT: This appears to be just in non NixOS systems
> 
> Is this definitely a new problem?  This isn't a self-contained app, so I'm surprised that this would change anything about how it finds libssl.

It is a new problem. 
Building from master works as per my screenshot 

I don't know if it's a blocker though
