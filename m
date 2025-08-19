From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] chromium,electron: fix build with rust 1.89.0
Date: Tue, 19 Aug 2025 17:53:45 +0000
Message-ID: <434962.c3201664025@nixpkgs.nixlore.dev>
In-Reply-To: <434962@nixpkgs.nixlore.dev>
References: <434962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434962#issuecomment-3201664025
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilylange thanks for the refinements and finding the correct upstream commit to pick!

I'm running builds to verify the new state of this PR now, but it's looking good so far (ignoring just that lint seems to be enough).
