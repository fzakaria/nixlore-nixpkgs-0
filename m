From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backrest: 1.10.1 -> 1.13.0
Date: Wed, 18 Feb 2026 18:41:43 +0000
Message-ID: <491229.c3922517032@nixpkgs.nixlore.dev>
In-Reply-To: <491229@nixpkgs.nixlore.dev>
References: <491229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491229#issuecomment-3922517032
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i've added a conditional hash for the webui pnpmDeps on darwin @iedame
> 
> (btw i think it's funny that another nixpkgs-review was run even when no changes were made)

I started another build with sandbox = false to rule out environment restrictions, as the initial logs were a bit erratic. I’ll need to do some further testing on my Mac when I have the time.
