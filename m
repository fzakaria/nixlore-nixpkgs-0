From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windows.mingw_w64: 12.0.0 -> 13.0.0
Date: Mon, 04 Aug 2025 22:35:26 +0000
Message-ID: <430515.c3152629889@nixpkgs.nixlore.dev>
In-Reply-To: <430515@nixpkgs.nixlore.dev>
References: <430515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430515#issuecomment-3152629889
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted to build the wine tests on my computer, but I just killed the build after 12 hours. Just building wine serially is fine, but I guess when it builds like four or five concurrently the scheduler can't handle it well.
