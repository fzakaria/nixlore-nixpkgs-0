From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Mon, 07 Sep 2026 03:40:11 +0000
Message-ID: <552984.r5127865836@nixpkgs.nixlore.dev>
In-Reply-To: <552984@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#pullrequestreview-5127865836
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO the only thing that should be clarified before merge is whether files created in download directory will be accessible to consuming services. Other items are nice to haves and can be addressed in follow-ups.

Let me know what you think about umask issue.
