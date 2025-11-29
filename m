From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davis: drop php pin
Date: Sat, 29 Nov 2025 01:20:42 +0000
Message-ID: <464338.c3590777559@nixpkgs.nixlore.dev>
In-Reply-To: <464338@nixpkgs.nixlore.dev>
References: <464338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464338#issuecomment-3590777559
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't tested, but these two comments look like 5.2.0 still has problems with php84?
https://github.com/tchapi/davis/issues/195#issuecomment-3255809071
https://github.com/tchapi/davis/issues/195#issuecomment-3259398434

And the author said they'd make a release, after 5.2.0 released:

https://github.com/tchapi/davis/issues/195#issuecomment-3455700162

So we have to upgrade to 5.3.0 first. Is this correct?
