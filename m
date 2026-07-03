From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcre2: modernize a bit
Date: Fri, 03 Jul 2026 11:41:45 +0000
Message-ID: <531821.c4875762997@nixpkgs.nixlore.dev>
In-Reply-To: <531821@nixpkgs.nixlore.dev>
References: <531821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531821#issuecomment-4875762997
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin: I picked this PR atop the current `staging-next` and built the first pcre2 during the stdenv bootstrap.  I don't have the patience for a full stdenv build, and this update doesn't appear to do major changes, so let's go.
