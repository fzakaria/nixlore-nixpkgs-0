From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Mon, 05 Oct 2026 16:24:37 +0000
Message-ID: <566483.r5417621937@nixpkgs.nixlore.dev>
In-Reply-To: <566483@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483#pullrequestreview-5417621937
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you check if everything works fine when AppArmor is enabled as well? (`security.apparmor.enable = true;`)

Other than that, left two small comments and I think we're good!

(i can't close the previously-opened threads, feel free to close them)
