From: "onelocked" <onelocked@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] andika: use installFonts
Date: Sun, 06 Sep 2026 22:37:17 +0000
Message-ID: <560702.c5562671445@nixpkgs.nixlore.dev>
In-Reply-To: <560702@nixpkgs.nixlore.dev>
References: <560702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560702#issuecomment-5562671445
X-GitHub-Login: onelocked
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why no webfonts? we expose this as an option in case something is wrong with webfonts for some reason, but these ones seem fine to me. If there is a particular reason, it probably warrants a comment, since as much as possible the idea is to provide as much as we can.

I left them out just to preserve the behavior of the previous package build. I agree with your point about providing as much as we can. I force pushed the new changes. 

Thank you!
