From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "rr: enable 32bit support"
Date: Sat, 13 Jun 2026 10:26:06 +0000
Message-ID: <531138.c4698249928@nixpkgs.nixlore.dev>
In-Reply-To: <531138@nixpkgs.nixlore.dev>
References: <531138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531138#issuecomment-4698249928
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think i just need to make 32bit support conditional on `isx86`?
