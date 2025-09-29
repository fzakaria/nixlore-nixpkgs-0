From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.catkin-pkg: (re)init at 1.1.0
Date: Mon, 29 Sep 2025 14:09:22 +0000
Message-ID: <447138.c3347193760@nixpkgs.nixlore.dev>
In-Reply-To: <447138@nixpkgs.nixlore.dev>
References: <447138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447138#issuecomment-3347193760
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Before merging, can you rebase to make the revert commit read as:
> > `python3Packages.catkin-pkg: revert package removal`
> 
> It's very common to use the standard commit message git generates for reverts, so I suggest you keep it. Maybe this should be documented as an acceptable commit message.

Ah fair enough. I couldn't see it documented anywhere so I took a quick grep through recent `git log` - if you're happy to keep the revert then all good!
