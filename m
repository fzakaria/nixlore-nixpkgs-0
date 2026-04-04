From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wolfssl: drop
Date: Sat, 04 Apr 2026 07:08:31 +0000
Message-ID: <504471.c4186633239@nixpkgs.nixlore.dev>
In-Reply-To: <504471@nixpkgs.nixlore.dev>
References: <504471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504471#issuecomment-4186633239
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Complete removal of wolfssl seems an overkill, from what I've read so far.  (I can suspect they wanted to avoid tivoization or something, but their reasons don't seem really relevant to us.)  We and other distros surely do have many GPLv3 packages which provide libraries.
