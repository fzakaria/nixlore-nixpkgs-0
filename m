From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitro: init at 0.3
Date: Thu, 11 Sep 2025 17:40:00 +0000
Message-ID: <441378.c3282031693@nixpkgs.nixlore.dev>
In-Reply-To: <441378@nixpkgs.nixlore.dev>
References: <441378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441378#issuecomment-3282031693
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a response from upstream. The package previously used the older APIs and even linked [the exact commit where they were switched](https://git.vuxu.org/nitro/commit/?id=33aaf71500edc7fb23fb5b351d8cdfd7f9fa07ca) to use as a downstream patch. Also got a more comprehensive list of targets that support the new APIs then I could find otherwise. Might make a separate PR after this is merged for those changes.
