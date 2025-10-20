From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-25.05] jansson: 2.14 -> 2.14.1, fix build with CMake 4
Date: Mon, 20 Oct 2025 11:52:21 +0000
Message-ID: <442262.c3421751124@nixpkgs.nixlore.dev>
In-Reply-To: <442262@nixpkgs.nixlore.dev>
References: <442262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442262#issuecomment-3421751124
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we needed to backport the cmake 4 fix, but it shouldn't hurt.  The bump itself does look suitable, by glancing at the announcement.
