From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.88.0 -> 1.89.0
Date: Fri, 08 Aug 2025 18:38:18 +0000
Message-ID: <431899.c3168975611@nixpkgs.nixlore.dev>
In-Reply-To: <431899@nixpkgs.nixlore.dev>
References: <431899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431899#issuecomment-3168975611
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @emilazy seen that one before?

No. I guess we’ll have to backport patches for detecting Tahoe on its release (maybe because they changed the versioning scheme). More motivation to remove unsupported LLVMs…

(Patches welcome before that, of course.)
