From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] openssh: default withLdns to false
Date: Thu, 19 Nov 2026 00:32:33 +0000
Message-ID: <578329.c6995870664@nixpkgs.nixlore.dev>
In-Reply-To: <578329@nixpkgs.nixlore.dev>
References: <578329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578329#issuecomment-6995870664
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's fine with me. In the future, I will likely play a bit more devil's advocate here. It's the kind of thing that could have sat in unstable, but there were multiple people who thought it was a good change.

Also in the future, if there's a changelog entry (as there may have wanted to be for this change) it would have ruled out the backport altogether in my logic for backports. Hence why I asked "is this really breaking" – oh, no changelog, everything looks fine then.
