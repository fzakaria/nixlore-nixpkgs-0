From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation needed for migrating Grafana secret key
Date: Tue, 03 Mar 2026 08:30:14 +0000
Message-ID: <495278.c3989482631@nixpkgs.nixlore.dev>
In-Reply-To: <495278@nixpkgs.nixlore.dev>
References: <495278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495278#issuecomment-3989482631
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything seems to work (including logging in and old time series data) after setting a new key and doing _nothing else._ So now I'm very confused what this key is actually used for. Or does Grafana automatically re-encrypt in this case?
