From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages.services.default: init
Date: Sat, 29 Aug 2026 21:44:51 +0000
Message-ID: <554366.r5059213541@nixpkgs.nixlore.dev>
In-Reply-To: <554366@nixpkgs.nixlore.dev>
References: <554366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554366#pullrequestreview-5059213541
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Apologies for the late review, something personal got in the way.

A few remarks, do whatever you want with it. I hope I don't come across as harsh or unnecessarily nitpicky, as I think this generally already looks very nice. I only think the mkdir call (and with it the default storage directory, and the working directory definition) should really be improved, so I am still requesting changes instead of approval with comments.
