From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxer-canary-bin: init at 2026.1113.44516
Date: Thu, 20 Aug 2026 09:36:33 +0000
Message-ID: <552820.c5354108649@nixpkgs.nixlore.dev>
In-Reply-To: <552820@nixpkgs.nixlore.dev>
References: <552820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552820#issuecomment-5354108649
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Restarting action workflows is not something i am able to do myself, correct?

Indeed, that requires the commit bit

> Also do you know how i can see why ofborg is saying ofborg-internal-error, or how i can fix that?

I actually don't think ofborg is running at all anymore, which makes me wonder why there are so many recent PRs with the error label (or why the label still exists).
