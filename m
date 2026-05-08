From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspa: fix build with gcc 15
Date: Fri, 08 May 2026 11:25:39 +0000
Message-ID: <518001.c4406033605@nixpkgs.nixlore.dev>
In-Reply-To: <518001@nixpkgs.nixlore.dev>
References: <518001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518001#issuecomment-4406033605
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for updating!

This issue is worth bringing upstream as R&K signatures are dropped in newer C standards.

Could you help build `rasp.tests` as well? It contains an automated functionality test.
