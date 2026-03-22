From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ardour: add aarch64-darwin support
Date: Sun, 22 Mar 2026 14:41:44 +0000
Message-ID: <502132.c4106369284@nixpkgs.nixlore.dev>
In-Reply-To: <502132@nixpkgs.nixlore.dev>
References: <502132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502132#issuecomment-4106369284
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two main developers of Ardour are very closed off and rarely accept changes upstream. They absolutely will not accept changes to the build environment, especially since it involves a paywall. In fact, I've submitted pull requests to fix the build scripts, but they haven't been merged.

Understood. I will consider creating a separate macOS-specific recipe as a separate package. Sorry for taking up your time.

Thank you for your assistance.
