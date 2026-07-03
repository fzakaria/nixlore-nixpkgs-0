From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcre2: 10.46 -> 10.47, modernize
Date: Fri, 03 Jul 2026 10:15:23 +0000
Message-ID: <506980.c4875149847@nixpkgs.nixlore.dev>
In-Reply-To: <506980@nixpkgs.nixlore.dev>
References: <506980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506980#issuecomment-4875149847
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin: I picked this PR atop the current `staging-next` and built the first pcre2 during the stdenv bootstrap.  I don't have the patience for a full stdenv build, and this update doesn't appear to do major changes, so let's go.
