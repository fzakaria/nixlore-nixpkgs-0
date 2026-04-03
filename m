From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: provide fallback passthru values on the symlink variant
Date: Fri, 03 Apr 2026 07:37:43 +0000
Message-ID: <503386.c4182341600@nixpkgs.nixlore.dev>
In-Reply-To: <503386@nixpkgs.nixlore.dev>
References: <503386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503386#issuecomment-4182341600
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see what the advantage is of having to pull in and go through `nodejs-slim` to get the src of `nodejs`. I'd prefer #501357
