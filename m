From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.osc-lib: 4.2.0 -> 4.3.0
Date: Fri, 26 Dec 2025 15:25:04 +0000
Message-ID: <472627.c3693011522@nixpkgs.nixlore.dev>
In-Reply-To: <472627@nixpkgs.nixlore.dev>
References: <472627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472627#issuecomment-3693011522
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:wave: Most of OpenStack client's tests fails because they import `osc_lib.tests` which has been deprecated.  

I suggest waiting for upstream to patch before upgrading :smile:
