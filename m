From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.60.0 -> 0.60.3
Date: Sun, 08 Feb 2026 12:32:25 +0000
Message-ID: <488091.c3867097760@nixpkgs.nixlore.dev>
In-Reply-To: <488091@nixpkgs.nixlore.dev>
References: <488091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488091#issuecomment-3867097760
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing test is (again) a false positive because the runner doesn't have kvm.
