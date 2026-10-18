From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add configure target for aarch64
Date: Sun, 18 Oct 2026 05:14:32 +0000
Message-ID: <574615.c6245999443@nixpkgs.nixlore.dev>
In-Reply-To: <574615@nixpkgs.nixlore.dev>
References: <574615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574615#issuecomment-6245999443
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to expand the scope to all those other targets as well. Not really sure how to test such a change though, since I don't have access to the vast majority of these platforms. Seems fairly low risk since it's just taking advantage of upstream maintained targets, so I feel like compilation tests should be sufficient. Do you agree?
