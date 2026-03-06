From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] stremio-linux-shell: init at 1.0.0-beta.13
Date: Fri, 06 Mar 2026 13:42:28 +0000
Message-ID: <497045.r3903787349@nixpkgs.nixlore.dev>
In-Reply-To: <497045@nixpkgs.nixlore.dev>
References: <497045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497045#pullrequestreview-3903787349
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Should be acceptable for the release as it's a new package
- Verified that the package builds on both `x86_64-linux` and `aarch64-linux`
- Verified that playing video works on `x86_64-linux`
- Verified that logging in and then playing video works on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
