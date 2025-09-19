From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Get julia working on aarch64-darwin (redux)
Date: Fri, 19 Sep 2025 08:19:46 +0000
Message-ID: <434986.c3311136800@nixpkgs.nixlore.dev>
In-Reply-To: <434986@nixpkgs.nixlore.dev>
References: <434986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434986#issuecomment-3311136800
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just rebased this on the latest `master` and tested it again. It builds fine on 1.9, 1.10, and 1.11. I ran the top 500 most popular packages on 1.10 and got a 100% success rate.

Friendly ping @NickCao, do you think you could take a look at this?
