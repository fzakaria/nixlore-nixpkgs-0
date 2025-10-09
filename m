From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write{,-bin}: update, add update script, and refactor
Date: Thu, 09 Oct 2025 14:40:34 +0000
Message-ID: <437318.c3386189792@nixpkgs.nixlore.dev>
In-Reply-To: <437318@nixpkgs.nixlore.dev>
References: <437318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437318#issuecomment-3386189792
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we need the same package twice? Unless we have a pretty good justification, we should drop the bin variant.

I explained the reason in the PR text. There is a bug in the souce version that I did not find a way to fix. The bin package can be dropped if it is fixed.
