From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses.eclipse-committers: 4.37 -> 4.38
Date: Fri, 12 Dec 2025 00:44:47 +0000
Message-ID: <469676.c3644416386@nixpkgs.nixlore.dev>
In-Reply-To: <469676@nixpkgs.nixlore.dev>
References: <469676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469676#issuecomment-3644416386
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like one of the mirrors for eclipse downloads is being flaky right now.  I'll open a manual PR for this update soon, which will include a patch to the update script to make it retry a few times.
