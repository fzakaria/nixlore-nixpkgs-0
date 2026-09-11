From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fall back to packaged schemas for internal settings
Date: Fri, 11 Sep 2026 13:50:05 +0000
Message-ID: <507455.c5635396532@nixpkgs.nixlore.dev>
In-Reply-To: <507455@nixpkgs.nixlore.dev>
References: <507455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507455#issuecomment-5635396532
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> confirms to work with GNOME

For what it's worth, I've successfully tested this PR's effect for KMyMoney on GNOME mid April 2026, see https://github.com/NixOS/nixpkgs/pull/507455#issuecomment-4241816418. As far as I can tell, this PR's diff hasn't changed since, so I hope that result is still somewhat valid. (Of course, `master` and `staging` got lots of changes in the meantime.)
