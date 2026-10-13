From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DigiDoc improper signature verification
Date: Tue, 13 Oct 2026 19:27:26 +0000
Message-ID: <573669.c6153454617@nixpkgs.nixlore.dev>
In-Reply-To: <573669@nixpkgs.nixlore.dev>
References: <573669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573669#issuecomment-6153454617
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/open-eid/libdigidocpp/pull/735 got released in https://github.com/open-eid/libdigidocpp/releases/tag/v4.5.0, which bumped in nixpkgs in https://github.com/NixOS/nixpkgs/pull/554324.

26.05 uses libdigidocpp 4.4.0. Let's backport that version bump.
