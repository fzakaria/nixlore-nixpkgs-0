From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b4: expose misc/ source tree via passthru.src-misc & emacs & vim plugin
Date: Thu, 20 Aug 2026 16:07:38 +0000
Message-ID: <543347.c5358543456@nixpkgs.nixlore.dev>
In-Reply-To: <543347@nixpkgs.nixlore.dev>
References: <543347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543347#issuecomment-5358543456
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is easy to make `gitUpdater` support it.  I plan to do it in https://github.com/NixOS/nixpkgs/pull/544413.  That PR already has the implementation for `unstableGitUpdater`, as a proof of concept.
