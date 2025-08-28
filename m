From: "aguirre-matteo" <aguirre-matteo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibrePlugins.epubmerge: init at 3.2.0
Date: Thu, 28 Aug 2025 00:51:52 +0000
Message-ID: <435104.c3230606700@nixpkgs.nixlore.dev>
In-Reply-To: <435104@nixpkgs.nixlore.dev>
References: <435104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435104#issuecomment-3230606700
X-GitHub-Login: aguirre-matteo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could place the result directly at `$out`, instead of `$out/${pname}.zip`.
