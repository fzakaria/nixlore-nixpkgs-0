From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Tue, 03 Mar 2026 10:41:28 +0000
Message-ID: <495715.c3990151137@nixpkgs.nixlore.dev>
In-Reply-To: <495715@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#issuecomment-3990151137
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In this case yes, it'd reduce the amount of commits in half and that can be very helpful in this case.
> 
> Thanks for the reply, that makes sense. My original concern was that I don't want my separate commits to trigger rebuilds when they are merged from a different PR, but if that's not a concern, I'll go head and cherry-pick the cleanup commits out to a different branch.

Please open that PR after this one, to reduce potential merge conflicts.
