From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.41.1 -> 0.42.0
Date: Thu, 03 Sep 2026 13:20:33 +0000
Message-ID: <559061.r5102422377@nixpkgs.nixlore.dev>
In-Reply-To: <559061@nixpkgs.nixlore.dev>
References: <559061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559061#pullrequestreview-5102422377
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

not super familiar with tinygo, but generally looks good. tested building `tinygo` and its dependent (`go-away`) on x86_64-linux.

one minor note: you can squash this into one `tinygo: 0.41.1 -> 0.42.0` as per standard nixpkgs practice, no need for two

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
