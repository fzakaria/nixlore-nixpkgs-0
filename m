From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbeautify: 2.27.0 -> 3.1.1
Date: Thu, 30 Oct 2025 07:06:01 +0000
Message-ID: <437876.r3397718416@nixpkgs.nixlore.dev>
In-Reply-To: <437876@nixpkgs.nixlore.dev>
References: <437876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437876#pullrequestreview-3397718416
X-GitHub-Login: siddarthkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't like the fact that this PR updates too many things in this derivation when the title suggests that you just want to bump version from 2.27 to 2.30
This is classic overengineering, please remove the un-necessary changes.
