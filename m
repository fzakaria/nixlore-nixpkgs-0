From: "jakobkukla" <jakobkukla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaml-cpp: 0.8.0 -> 0.9.0
Date: Sat, 14 Feb 2026 12:45:11 +0000
Message-ID: <490173.c3901850509@nixpkgs.nixlore.dev>
In-Reply-To: <490173@nixpkgs.nixlore.dev>
References: <490173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490173#issuecomment-3901850509
X-GitHub-Login: jakobkukla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's why the builds failed for me as well. It takes a huge amount of RAM. Do you know, which packages are the offending ones? If so, I can retry and exclude them with `-P`.
