From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.555.3 -> 2.568.1
Date: Sun, 12 Jul 2026 19:37:39 +0000
Message-ID: <540155.c4952495136@nixpkgs.nixlore.dev>
In-Reply-To: <540155@nixpkgs.nixlore.dev>
References: <540155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540155#issuecomment-4952495136
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Sorry, I just noticed that your PR already fixes related packages. I've ran the Jenkins tests on my local machine using your PR with this update on top and everything is still good. Since this update fixes lots of CVEs, could we leave it at that and merge it despite tests not working?
