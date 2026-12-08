From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gonic through 0.23.0 Memory Exhaustion via Avatar Upload Image Dimensions
Date: Tue, 08 Dec 2026 18:01:23 +0000
Message-ID: <599310.c7526142946@nixpkgs.nixlore.dev>
In-Reply-To: <599310@nixpkgs.nixlore.dev>
References: <599310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599310#issuecomment-7526142946
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doubtful of the "severity: high" as it requires an existing user to crash the instance. How many people are creating accounts for untrusted users to stream their self-hosted music? I'll backport the patch tomorrow - given that it's been in master for a month without a new release being cut suggests that upstream feels similarly.
