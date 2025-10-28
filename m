From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: apply fix for CVE-2025-62813
Date: Tue, 28 Oct 2025 07:57:01 +0000
Message-ID: <455945.r3387146800@nixpkgs.nixlore.dev>
In-Reply-To: <455945@nixpkgs.nixlore.dev>
References: <455945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455945#pullrequestreview-3387146800
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> it marks the CVE as "treated" on the nixpkgs side which will limit the chance of another nixpkgs maintainers or consumers to waste some time analyzing the issue.

That's a good point.

I'm convinced that this is the least painful way to deal with those for now.

Reviewed-by: tobim <tobim@users.noreply.github.com>
