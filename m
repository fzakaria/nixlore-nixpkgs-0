From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-celery-beat: cleanup, skip failing test
Date: Mon, 22 Dec 2025 22:57:51 +0000
Message-ID: <472657.r3606025345@nixpkgs.nixlore.dev>
In-Reply-To: <472657@nixpkgs.nixlore.dev>
References: <472657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472657#pullrequestreview-3606025345
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the fix! I've seen this package fail a couple of times.

First bad commit is 83e2a400e6e477cd25f7bfb0be69686ddf763f3f, ignoring this test should be harmless.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
