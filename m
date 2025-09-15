From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Mon, 15 Sep 2025 14:24:09 +0000
Message-ID: <442910.c3292449689@nixpkgs.nixlore.dev>
In-Reply-To: <442910@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#issuecomment-3292449689
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I need a few quiet hours for a closer review. While this looks pretty nice and promising, there are a few aspects (like the ad-hoc check if certain dependencies are required) that I'm afraid will cause major maintenance pain on upgrades and I don't have the time & spoons currently to think of suggestion on how to make this a little better.
