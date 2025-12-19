From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Corretto{11,17,21}: update to latest release & build with Gradle8
Date: Fri, 19 Dec 2025 13:59:23 +0000
Message-ID: <459071.c3675187186@nixpkgs.nixlore.dev>
In-Reply-To: <459071@nixpkgs.nixlore.dev>
References: <459071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459071#issuecomment-3675187186
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, I don't like the fact that we need to patch the build scripts manually but the code change itself looks trivial.

Cool, thanks! I don't like this neither but I felt it was acceptable since we rather quickly remove old(er) Java versions so these patches will fade out just naturally.

Thanks for merging!
