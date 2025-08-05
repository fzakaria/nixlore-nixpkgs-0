From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop tuynia
Date: Tue, 05 Aug 2025 17:21:08 +0000
Message-ID: <431156.c3155980987@nixpkgs.nixlore.dev>
In-Reply-To: <431156@nixpkgs.nixlore.dev>
References: <431156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431156#issuecomment-3155980987
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't have said it better myself, @emilazy.

The PR they prepared appeared to be the highest-quality one yet in removing `with lib;` from various sections, so I was well on my way to merging it once I had that spare moment to read through the code that produced it in depth and convince myself it was going to do things right... and pushing a change to put the 55,000 line change in the ignore-for-blame list.

The communication difficulties and intense assertion of "quiet!" made me believe that they weren't used to be in a bazaar such as Nixpkgs. Sad!
