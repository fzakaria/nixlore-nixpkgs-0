From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 25.2.6 -> 25.3.0
Date: Mon, 24 Nov 2025 09:40:21 +0000
Message-ID: <461866.c3569786661@nixpkgs.nixlore.dev>
In-Reply-To: <461866@nixpkgs.nixlore.dev>
References: <461866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461866#issuecomment-3569786661
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That crash signature is unfortunately very incomplete so it will count every single Mesa crash. That said, I think we may have to revert, unless someone steps up to investigate this upstream, because the person who wrote the original change is on vacation...
