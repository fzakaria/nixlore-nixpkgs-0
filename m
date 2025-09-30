From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aider-chat-full: flake8 linting broken due to nix-package processing
Date: Tue, 30 Sep 2025 04:03:07 +0000
Message-ID: <447336.c3349861147@nixpkgs.nixlore.dev>
In-Reply-To: <447336@nixpkgs.nixlore.dev>
References: <447336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447336#issuecomment-3349861147
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your report! The current patch in unstable channel has been rewritten in #411827, I will try to backport this PR.
