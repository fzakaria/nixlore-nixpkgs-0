From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl, jpegli: Fix file conflicts when installed together (proper split outputs)
Date: Sat, 20 Jun 2026 10:18:15 +0000
Message-ID: <533572.c4757316151@nixpkgs.nixlore.dev>
In-Reply-To: <533572@nixpkgs.nixlore.dev>
References: <533572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533572#issuecomment-4757316151
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I will just split lib and bin out, and then remove the benchmark thing.
