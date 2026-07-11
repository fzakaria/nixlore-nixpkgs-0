From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-continuwuity: 0.5.10 -> 26.6.1
Date: Sat, 11 Jul 2026 16:33:50 +0000
Message-ID: <540449.c4947712101@nixpkgs.nixlore.dev>
In-Reply-To: <540449@nixpkgs.nixlore.dev>
References: <540449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540449#issuecomment-4947712101
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The breaking change of LDAP removal seems like a blocker for backporting. If users want the benefits of stability they can pull from unstable, but such breaking changes violate the spirit of stable.
