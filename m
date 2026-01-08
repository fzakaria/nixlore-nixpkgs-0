From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: prepare Rust packages for structuredAttrs by putting variables in env
Date: Thu, 08 Jan 2026 08:41:30 +0000
Message-ID: <472376.c3722815881@nixpkgs.nixlore.dev>
In-Reply-To: <472376@nixpkgs.nixlore.dev>
References: <472376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472376#issuecomment-3722815881
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reverting, @SFrijters you'll want to target staging with this again.

It seems like CI didn't run to completion on this one (?), at least there is a red X on the last commit somehow. Not sure why it was possible to merge and why it was labeled with rebuilds and... @NixOS/nixpkgs-ci you might be interested in this.
