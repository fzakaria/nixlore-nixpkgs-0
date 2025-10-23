From: "mbevc1" <mbevc1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-vault: 7.2.0 -> 7.7.5, switch to maintained fork
Date: Thu, 23 Oct 2025 20:18:45 +0000
Message-ID: <454705.c3438973966@nixpkgs.nixlore.dev>
In-Reply-To: <454705@nixpkgs.nixlore.dev>
References: <454705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454705#issuecomment-3438973966
X-GitHub-Login: mbevc1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, CGO needs to be disabled in order to statically link OS deps on different platforms
