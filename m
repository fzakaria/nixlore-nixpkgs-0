From: "tbracquart" <tbracquart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: add openFirewall option
Date: Mon, 20 Jul 2026 18:49:39 +0000
Message-ID: <543442.c5025958462@nixpkgs.nixlore.dev>
In-Reply-To: <543442@nixpkgs.nixlore.dev>
References: <543442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543442#issuecomment-5025958462
X-GitHub-Login: tbracquart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All feedback has been addressed:
- Simplified descriptions per @SuperSandro2000's suggestions
- Removed the test that wasn't really testing kdeconnect
- Applied @Blul42's suggestion for a dynamic default
- The `enable` and `openFirewall` options are now truly independent

Ready for another look whenever convenient!
