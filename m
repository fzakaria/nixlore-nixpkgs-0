From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build with debug assertions disabled
Date: Fri, 02 Oct 2026 08:31:55 +0000
Message-ID: <569325.c5948255101@nixpkgs.nixlore.dev>
In-Reply-To: <569325@nixpkgs.nixlore.dev>
References: <569325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569325#issuecomment-5948255101
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs doesn't help by not satisfying `get_option('buildtype') == 'release'`
