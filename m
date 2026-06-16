From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zen-notes: init at v2.3.0
Date: Tue, 16 Jun 2026 19:53:43 +0000
Message-ID: <531304.r4509852301@nixpkgs.nixlore.dev>
In-Reply-To: <531304@nixpkgs.nixlore.dev>
References: <531304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531304#pullrequestreview-4509852301
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for making your first contribution!  One thing I'm seeing is that we're fetching the AppImage, which is less flexible for different systems.  In most cases, we try to build from source when it's available and feasible.  It would also help if you condensed your commits two just the one adding yourself as a maintainer and then one creating the package (with the same title as this PR).  Feel free to ping me if you have any questions!
