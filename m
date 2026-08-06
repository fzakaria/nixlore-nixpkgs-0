From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gomuks(-(web|desktop))?`: refactor
Date: Thu, 06 Aug 2026 14:51:45 +0000
Message-ID: <549626.c5206379415@nixpkgs.nixlore.dev>
In-Reply-To: <549626@nixpkgs.nixlore.dev>
References: <549626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549626#issuecomment-5206379415
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, at some point, we have to decide whether we want to keep `gomuks`. `river-classic` isn't maintained either (although a bit more than `gomuks-tui`), but I agree that there is some point in keeping it around, as long as it does not break. But the situation is different, it was kept in its own repo, and I guess, if there was a serious issue, there would be some emergency maintenance done. `gomuks-tui`, is, afaik, completely abandoned.
