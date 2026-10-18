From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipmunk: 7.0.3 -> 7.0.3-unstable-2026-01-08
Date: Sun, 18 Oct 2026 09:33:47 +0000
Message-ID: <565373.c6248290777@nixpkgs.nixlore.dev>
In-Reply-To: <565373@nixpkgs.nixlore.dev>
References: <565373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565373#issuecomment-6248290777
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why switch to unstable?

This was already using the original author repo's patch, and there hasn't been a new release in 7 years, despite the 41 commits it's received in that timespan.

I could switch to the stable version + patch, but that would lose on some of the fixes introduced since.
