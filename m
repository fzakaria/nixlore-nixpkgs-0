From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus: 6.15.0 -> 6.16.0
Date: Sat, 30 Aug 2025 02:34:08 +0000
Message-ID: <438381.c3238875972@nixpkgs.nixlore.dev>
In-Reply-To: <438381@nixpkgs.nixlore.dev>
References: <438381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438381#issuecomment-3238875972
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-linux tests passing in ofborg is a good sign. I consistently can't run the full suite on x86 for some frustrating reason, but containers and virtual machines were both started and modified before it died. Just a reminder the aarch64 tests skip VMs.
