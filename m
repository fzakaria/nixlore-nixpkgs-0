From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ob-xf: set strictDeps and __structuredAttrs
Date: Thu, 14 May 2026 21:19:34 +0000
Message-ID: <519933.c4454828133@nixpkgs.nixlore.dev>
In-Reply-To: <519933@nixpkgs.nixlore.dev>
References: <519933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519933#issuecomment-4454828133
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Juce includes curl if present but doesn’t if not. We tell it to not use it even if present
> 
> so your option to make it available but the synth will be unchanged if it’s not there or there

I guess the same goes for expat?



PS: for those that don't know: baconpaul is one of the main contributers of ob-xf.
