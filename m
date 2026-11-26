From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cjson: enable strictDeps, enable structuredAttrs, modernize
Date: Thu, 26 Nov 2026 17:46:07 +0000
Message-ID: <593517.c7199609895@nixpkgs.nixlore.dev>
In-Reply-To: <593517@nixpkgs.nixlore.dev>
References: <593517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593517#issuecomment-7199609895
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ethancedwards8 FYI, the latest batch of PRs is (mostly) about getting `pkgsStrict.pkgsStructured` to `ffmpeg-headless`; that's another expensive package to get to when rebuilding locally.
