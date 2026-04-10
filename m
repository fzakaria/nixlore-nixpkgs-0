From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/llama-cpp: add multi-instance support
Date: Fri, 10 Apr 2026 23:04:58 +0000
Message-ID: <488117.c4227251706@nixpkgs.nixlore.dev>
In-Reply-To: <488117@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117#issuecomment-4227251706
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yuannan 

I hope you are doing well.

I'm still struggling here, cos I'm having to maintain the overlay with my local version of nixpkgs, and llama-cpp is obviously moving rapidly forwards.  I've also moved some of my GPUs around, so now I need that local nixpkgs on x2 machines, so it's just getting ugly.

The the post above, I demonstrated that we can run multiple CPU based llama-cpp instances, which I think is a way to show how multiple instances are supported, even if they are CPU rather than GPU.
https://github.com/NixOS/nixpkgs/pull/488117#issuecomment-4123989552

I suppose another option might be for us to have a realtime call, and I could show you my system, or we could find somebody else out there who has multiple GPUs?  I'm in Los Anegles

Thanks in advance
