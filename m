From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: package update restarts all instances
Date: Thu, 30 Oct 2025 15:22:38 +0000
Message-ID: <438214.c3468578504@nixpkgs.nixlore.dev>
In-Reply-To: <438214@nixpkgs.nixlore.dev>
References: <438214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438214#issuecomment-3468578504
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No it's not intentional, that PR should not have caused this and should have been solved by the closing PR. Did `incus-startup` restart on your switch?
