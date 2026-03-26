From: "HarisDotParis" <HarisDotParis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] keystore-explorer: use jdk17
Date: Thu, 26 Mar 2026 13:48:47 +0000
Message-ID: <503750.c4134990129@nixpkgs.nixlore.dev>
In-Reply-To: <503750@nixpkgs.nixlore.dev>
References: <503750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503750#issuecomment-4134990129
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport is necessary as the current version doesn't start on stable due to the unsupported/old JDK version currently present there.
