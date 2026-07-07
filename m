From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devsy, devsy-desktop: init at 1.16.2
Date: Tue, 07 Jul 2026 07:30:51 +0000
Message-ID: <539095.c4901265306@nixpkgs.nixlore.dev>
In-Reply-To: <539095@nixpkgs.nixlore.dev>
References: <539095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539095#issuecomment-4901265306
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’d suggest splitting this into two packages, `devsy` and `devsy-desktop`, in line with [the pattern used by many existing packages](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20-desktop&type=code).

Also, please organize your commits by package.
