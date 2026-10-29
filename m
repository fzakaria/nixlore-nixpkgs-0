From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `meta.problems` cause eval CI to fail!
Date: Thu, 29 Oct 2026 20:37:20 +0000
Message-ID: <523712.c6507755969@nixpkgs.nixlore.dev>
In-Reply-To: <523712@nixpkgs.nixlore.dev>
References: <523712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523712#issuecomment-6507755969
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, I agree with @whispersofthedawn's analysis, and think the limitation should honestly be dropped. I'd be happy to review a PR that allowed CI to simply ignore problems failing for a package.
