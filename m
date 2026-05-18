From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: split out *2john scripts into john-data
Date: Mon, 18 May 2026 17:10:44 +0000
Message-ID: <521623.c4480030712@nixpkgs.nixlore.dev>
In-Reply-To: <521623@nixpkgs.nixlore.dev>
References: <521623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521623#issuecomment-4480030712
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we should split the package similar to what Kali Linux does and introduce a second package containing all the *2john scripts.
https://www.kali.org/tools/john/

Also this is related to: https://github.com/NixOS/nixpkgs/issues/81418
