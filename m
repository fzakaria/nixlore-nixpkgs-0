From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Remove single-use trivial utility method
Date: Sun, 14 Dec 2025 17:04:49 +0000
Message-ID: <470477.c3651675845@nixpkgs.nixlore.dev>
In-Reply-To: <470477@nixpkgs.nixlore.dev>
References: <470477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470477#issuecomment-3651675845
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any changes to the test driver rebuild all tests, as they all depend on the test driver.
