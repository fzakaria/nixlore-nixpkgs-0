From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: server error after sending prompt
Date: Mon, 14 Sep 2026 17:08:05 +0000
Message-ID: <563241.c5667743069@nixpkgs.nixlore.dev>
In-Reply-To: <563241@nixpkgs.nixlore.dev>
References: <563241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563241#issuecomment-5667743069
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, seems like it. I also just tested https://github.com/anomalyco/opencode/pull/48397 as a patch, and that also resolves the issue.
