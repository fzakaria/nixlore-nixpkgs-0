From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: enable tests on darwin
Date: Sat, 10 Oct 2026 06:14:04 +0000
Message-ID: <548624.c6094547305@nixpkgs.nixlore.dev>
In-Reply-To: <548624@nixpkgs.nixlore.dev>
References: <548624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548624#issuecomment-6094547305
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll probably disable the tests, at least on linux.  They're requiring lots of manual restarts persistently, and there's even no `.meta.maintainers` who could do something about it.
