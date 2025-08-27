From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: require GitHub handle (enforce via CI)
Date: Wed, 27 Aug 2025 08:48:31 +0000
Message-ID: <437085.c3227339745@nixpkgs.nixlore.dev>
In-Reply-To: <437085@nixpkgs.nixlore.dev>
References: <437085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437085#issuecomment-3227339745
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's entirely unreasonable to request building such a system to be able to ping 3 out of 4583 maintainers. It is much more reasonable to require that everyone supports the primary notification channel.

Precisely. We shouldn't make our lives more difficult for a tiny minority that is still using GitHub anyway. I'm not sure why this was even a discussion in the first place. The options here seem pretty clear, and this should not be blocked further.

If we ever move off GitHub, NixOS' own identity provider would render all of this obsolete. Unfortunately, we're not there yet, so it's a bit of a moot point.
