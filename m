From: "silmaril42" <silmaril42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] add jalbum 37.7
Date: Mon, 21 Jul 2025 09:55:46 +0000
Message-ID: <426724.c3095979967@nixpkgs.nixlore.dev>
In-Reply-To: <426724@nixpkgs.nixlore.dev>
References: <426724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426724#issuecomment-3095979967
X-GitHub-Login: silmaril42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure how we can handle this:
The download version changes without a change in the version number on the website.
They only tell us it's 37.7, while the content is updated and changes the third digit (currently 37.7.3), which we see in the splash screen of the starting application (I don't know yet, if there are other places with this information).
