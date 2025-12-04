From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ansible-compat: 25.1.5 -> 25.8.1
Date: Thu, 04 Dec 2025 10:08:14 +0000
Message-ID: <460755.c3611276042@nixpkgs.nixlore.dev>
In-Reply-To: <460755@nixpkgs.nixlore.dev>
References: <460755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460755#issuecomment-3611276042
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After merging a breakage, I believe it's typically best to merge a fix _immediately_.  Even if it's a revert (which should be very simple to do).  And of course, afterwards it's possible to work on a better solution
