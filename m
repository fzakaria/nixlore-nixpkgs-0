From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mojo-bin: init at 1.0.0
Date: Sun, 13 Sep 2026 04:16:07 +0000
Message-ID: <559250.r5189488389@nixpkgs.nixlore.dev>
In-Reply-To: <559250@nixpkgs.nixlore.dev>
References: <559250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559250#pullrequestreview-5189488389
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the changes. I noticed a mistake in the previous patch, and the lock file didn’t include aarch64-darwin. Fixing these issues should get the CI to green.
