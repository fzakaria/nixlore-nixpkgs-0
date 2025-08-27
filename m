From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: 1.4.1 -> 1.4.5; add update script
Date: Wed, 27 Aug 2025 05:03:27 +0000
Message-ID: <437372.c3226744494@nixpkgs.nixlore.dev>
In-Reply-To: <437372@nixpkgs.nixlore.dev>
References: <437372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437372#issuecomment-3226744494
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird. I can reproduce the same error on a macOS VM on nixpkgs master branch for `apkeditor` as well as some other packages using Gradle such as `freerouting`, but apparently Hydra successfully built them.
