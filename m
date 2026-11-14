From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current state of teleport - How to proceed?
Date: Sat, 14 Nov 2026 21:06:36 +0000
Message-ID: <579289.c6884204239@nixpkgs.nixlore.dev>
In-Reply-To: <579289@nixpkgs.nixlore.dev>
References: <579289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579289#issuecomment-6884204239
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream released the source code for up to 18.11.10, which is current release.
I figured out how to fix the rust part of the build after some trial and error and using the aforementioned wiki page.
That brings teleport in an okay state again, but I will watch the upcoming releases and if they are released as source code as well.
If source code releases fall behind again, I am willing to drop teleport. If others want to pick up maintaining teleport as a binary repackaging in this case, feel free to reach out.
