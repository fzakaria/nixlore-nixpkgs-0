From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.12.5 -> 1.12.6
Date: Sat, 31 Jan 2026 16:33:25 +0000
Message-ID: <477224.r3732987325@nixpkgs.nixlore.dev>
In-Reply-To: <477224@nixpkgs.nixlore.dev>
References: <477224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477224#pullrequestreview-3732987325
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream changes are minimal and non-breaking:

- Y4M loader: new format support (10/12/14/16-bit variants)
- Fix gradient rendering in larger images
- imlib2_view UI improvements
- Compiler warning fixes
- Build system tweaks

No API changes.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
