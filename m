From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] matrix-authentication-service: 0.17.1 -> 0.19.0
Date: Fri, 18 Jul 2025 09:10:10 +0000
Message-ID: <426203.c3088695867@nixpkgs.nixlore.dev>
In-Reply-To: <426203@nixpkgs.nixlore.dev>
References: <426203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426203#issuecomment-3088695867
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @fpletz 

> @teutat3s @Videl The `versionnCheckHook` is apparently doing something different on 25.05. Should we maybe only backport the version bump without the commit that adds the hook?

Sure, want me to open a PR from release-25.05 with only the version update? (or editing this PR's commits a bit)
