From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reproducible builds: nondeterministic NT_GNU_BUILD_ID in qt/kde packages
Date: Thu, 15 Jan 2026 09:48:40 +0000
Message-ID: <436703.c3753825640@nixpkgs.nixlore.dev>
In-Reply-To: <436703@nixpkgs.nixlore.dev>
References: <436703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436703#issuecomment-3753825640
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Observed again after all for ktexteditor and kate.

Interestingly while I get a different NT_GNU_BUILD_ID compared to hydra, I do get the same one for each build. I should try again on another day to see if it might be date-related.
