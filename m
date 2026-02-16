From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: drop packages unmaintained upstream
Date: Mon, 16 Feb 2026 01:00:34 +0000
Message-ID: <490832.r3806081147@nixpkgs.nixlore.dev>
In-Reply-To: <490832@nixpkgs.nixlore.dev>
References: <490832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490832#pullrequestreview-3806081147
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

In my opinion, limiting to the known-vulnerable packages would also be an acceptable outcome, but this is fine as is. (Indeed, I think this is preferable: I suspect, given the number of cargo/etc dependencies the not-known-to-be-vulnerable packages have, they won't be not-known-to-be-vulnerable for too much longer.)

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
