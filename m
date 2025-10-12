From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atuin-desktop: init at 0.1.3
Date: Sun, 12 Oct 2025 12:42:57 +0000
Message-ID: <448901.c3394331834@nixpkgs.nixlore.dev>
In-Reply-To: <448901@nixpkgs.nixlore.dev>
References: <448901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448901#issuecomment-3394331834
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would personally suggest merging this with only Linux support, wait for #451179, update and try to resolve the tests. If they are not fixed, then disable the tests on Darwin.
