From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 4.4.7 -> 4.4.8
Date: Thu, 17 Jul 2025 10:04:48 +0000
Message-ID: <425965.c3083445803@nixpkgs.nixlore.dev>
In-Reply-To: <425965@nixpkgs.nixlore.dev>
References: <425965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425965#issuecomment-3083445803
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ddogfoodd Unfortunately you need the same version of Qt on your system as Wireshark is built with. I'm not sure what the problem exactly is but I enountered the issue multiple times in the past with Qt applications.
