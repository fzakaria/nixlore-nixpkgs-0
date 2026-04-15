From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightcore: init at 3.2.2
Date: Wed, 15 Apr 2026 11:40:35 +0000
Message-ID: <506992.c4251670864@nixpkgs.nixlore.dev>
In-Reply-To: <506992@nixpkgs.nixlore.dev>
References: <506992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506992#issuecomment-4251670864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the review. I presume `makeDesktopItem.comment` and `makeDesktopItem.genericName` are both fine?

yeah, sure



> I see that one of the automated checks was cancelled due to a vulnerable package error, but no such thing comes up with my local builds. I can't find `glob` anywhere in the project, so it might just be some deep-rooted dependency.

I am not sure what check you mean exactly, at least I am not aware about such a thing in our CI.
