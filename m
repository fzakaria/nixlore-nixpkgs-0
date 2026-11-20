From: "Cosipa" <Cosipa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Fri, 20 Nov 2026 11:30:41 +0000
Message-ID: <585745.c7038429900@nixpkgs.nixlore.dev>
In-Reply-To: <585745@nixpkgs.nixlore.dev>
References: <585745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585745#issuecomment-7038429900
X-GitHub-Login: Cosipa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened an [upstream PR](https://github.com/token2/fido2-manage/pull/70) to fix the mismatched test vector. The nixpkgs substitution can be dropped once we update to a revision containing the fix.
