From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_immich_1.138.1_=E2=86=92_1.140.1?=
Date: Tue, 26 Aug 2025 15:26:51 +0000
Message-ID: <436076.c3224660605@nixpkgs.nixlore.dev>
In-Reply-To: <436076@nixpkgs.nixlore.dev>
References: <436076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436076#issuecomment-3224660605
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also been trying to get this to work. My approach was to get rid of the sub packages and build all components in a single buildPhase.
