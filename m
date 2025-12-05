From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] victoria{logs,metrics,traces}: Run tests from passthru for victoriametrics stacks
Date: Fri, 05 Dec 2025 12:26:29 +0000
Message-ID: <467252.c3616701149@nixpkgs.nixlore.dev>
In-Reply-To: <467252@nixpkgs.nixlore.dev>
References: <467252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467252#issuecomment-3616701149
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it be better to work with `recurseIntoAttrs` here so that we don't have to update the list here whenever a new test is added?

Yeah definitely, I'll change that, I was searching for it (as I had im mind that there was a function for it, but didn't find it. 

I'll update later today
