From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchMixDeps, mixRelease: move env variables into env
Date: Thu, 12 Feb 2026 13:15:15 +0000
Message-ID: <489754.c3890896131@nixpkgs.nixlore.dev>
In-Reply-To: <489754@nixpkgs.nixlore.dev>
References: <489754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489754#issuecomment-3890896131
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’d prefer if you remove buildMix from this so I don’t have to deal with the conflict in #475224

The relevant change should already be in that PR.
