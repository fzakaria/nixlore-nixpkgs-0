From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] zfs: Add /run/wrappers/bin to the script PATH. Some commands (e.g. smart) rely on being able to run sudo
Date: Wed, 19 Nov 2025 00:00:09 +0000
Message-ID: <463028.c3549950782@nixpkgs.nixlore.dev>
In-Reply-To: <463028@nixpkgs.nixlore.dev>
References: <463028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463028#issuecomment-3549950782
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t plan on merging this backport. 25.11 will be available in a couple weeks and stable users who need this can get it then.
