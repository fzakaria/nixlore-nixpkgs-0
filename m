From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khd: drop
Date: Fri, 19 Dec 2025 01:13:20 +0000
Message-ID: <472213.c3673006224@nixpkgs.nixlore.dev>
In-Reply-To: <472213@nixpkgs.nixlore.dev>
References: <472213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472213#issuecomment-3673006224
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ermyril/khd exists and has 3.0.0 if we want to keep this around for some reason, but as noted in https://web.archive.org/web/20190129042535/https://github.com/koekeishiya/khd/ it is unmaintained as of years ago so we probably want to drop anyway

EDIT: there's actually a few forks that we could use here, seems like, most of the useable ones only have 1 or 2 commits past 3.0.0 so it shouldn't really matter which we pick to get the tag
