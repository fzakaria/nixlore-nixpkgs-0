From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI rebuild guard should use a blocking review
Date: Sun, 05 Apr 2026 15:30:50 +0000
Message-ID: <506642.c4189061700@nixpkgs.nixlore.dev>
In-Reply-To: <506642@nixpkgs.nixlore.dev>
References: <506642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506642#issuecomment-4189061700
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think technically that would be fine, but I feel like that's somewhat worse UX? Plus it creates a risk of dismissing 2 blocking reasons even if only one is intended. (Not a huge risk, I think, but I think it's present.)
