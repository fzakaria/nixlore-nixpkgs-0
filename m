From: "Kruziikrel13" <Kruziikrel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keychron-udev-rules: init at 23-10-2025
Date: Thu, 23 Oct 2025 06:58:03 +0000
Message-ID: <454769.c3435437657@nixpkgs.nixlore.dev>
In-Reply-To: <454769@nixpkgs.nixlore.dev>
References: <454769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454769#issuecomment-3435437657
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ready to go now. Had to raise priority of rule, and reworked the rule so that idProduct doesn't have to be explicitly passed. Should implicitly support all keychron keyboards now.
