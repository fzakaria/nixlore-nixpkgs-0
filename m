From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: fix python autoconfig + set strictDeps, boost191: init at 1.91.0
Date: Sat, 16 May 2026 21:55:48 +0000
Message-ID: <519782.c4468313055@nixpkgs.nixlore.dev>
In-Reply-To: <519782@nixpkgs.nixlore.dev>
References: <519782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519782#issuecomment-4468313055
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, ok, actually, we were just not using our user-config.jam at all on python builds.
Now that's better :)
