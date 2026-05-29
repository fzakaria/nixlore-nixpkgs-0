From: "MatthieuGomes" <MatthieuGomes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Split kate into kate & kwrite
Date: Fri, 29 May 2026 13:37:09 +0000
Message-ID: <524536.c4575824791@nixpkgs.nixlore.dev>
In-Reply-To: <524536@nixpkgs.nixlore.dev>
References: <524536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524536#issuecomment-4575824791
X-GitHub-Login: MatthieuGomes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg 

Okay, thanks for your more developed answer ! 

The maintainability and uniformity is a great argument to me and I didn't take that in account to that extent, to be honest. 

May I then suggest to rename `kate` to `kate_n_kwrite` this way the package name does exactly it says : install kate AND kwrite. 

What do you think ? 

+ if possible, why not adding an option for users to hide/dereference on of the 2 programs ? I know it's a personal preference thing and should be dealt individually, but it might be a practical, and not that hard to maintain, feature to implement.

Would love to have your suggestions.

Thanks again, will close that PR after your answers.
