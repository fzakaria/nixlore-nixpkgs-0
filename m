From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xquartz: Fix (nontrusted) X forwarding and crashloop
Date: Wed, 17 Jun 2026 06:08:42 +0000
Message-ID: <532397.r4512788881@nixpkgs.nixlore.dev>
In-Reply-To: <532397@nixpkgs.nixlore.dev>
References: <532397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532397#pullrequestreview-4512788881
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There we go on those --replace subs now it'll be just clicking through without needing to worry about commits or anything all of these substitutions are required for XQuartz to work so --replace-fail is what is needed
