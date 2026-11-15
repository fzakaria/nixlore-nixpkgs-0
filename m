From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atac: 0.23.1 -> 0.24.0
Date: Sun, 15 Nov 2026 09:44:02 +0000
Message-ID: <587754.r5910074205@nixpkgs.nixlore.dev>
In-Reply-To: <587754@nixpkgs.nixlore.dev>
References: <587754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587754#pullrequestreview-5910074205
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

neither of the two skipped mqtt tests require network access. adding ca certs to the check phase makes them pass
