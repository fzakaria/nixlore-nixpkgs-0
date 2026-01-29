From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Thu, 29 Jan 2026 13:19:14 +0000
Message-ID: <483584.c3817654330@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3817654330
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `strictflexarrays3`
> 
> Just starting a build with this disabled now.

Tried both, disabling `strictflexarrays3` or `strictflexarrays1` seemed to not work for me when building `swiftPackages.swift-unwrapped`.
