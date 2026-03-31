From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: rip out update banner component from build
Date: Tue, 31 Mar 2026 21:10:39 +0000
Message-ID: <505459.r4040194208@nixpkgs.nixlore.dev>
In-Reply-To: <505459@nixpkgs.nixlore.dev>
References: <505459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505459#pullrequestreview-4040194208
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

If it works looks good. Trying to think about if it will be obvious if this patch is broken if they ever change the banner. Like if they rename the banner file then it will fail loudly at least.

Ps I think you forgot a word in your or description

Reviewed-by: huantianad <huantianad@users.noreply.github.com>
