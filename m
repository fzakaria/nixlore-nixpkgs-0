From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: restore libudev support for 2.4
Date: Thu, 12 Nov 2026 21:07:34 +0000
Message-ID: <587323.c6835973103@nixpkgs.nixlore.dev>
In-Reply-To: <587323@nixpkgs.nixlore.dev>
References: <587323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587323#issuecomment-6835973103
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also note that there's nothing stopping you from overriding to add this functionality in your config. Adding a patch and/or extra buildInput should be relatively simple.
