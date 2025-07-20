From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Fix various packages to build with mlibc
Date: Sun, 20 Jul 2025 08:39:02 +0000
Message-ID: <426772.c3094358057@nixpkgs.nixlore.dev>
In-Reply-To: <426772@nixpkgs.nixlore.dev>
References: <426772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426772#issuecomment-3094358057
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I'll go through the ones that disable tests due to mlibc and revert those.
