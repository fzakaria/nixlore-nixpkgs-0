From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluebuild: init at 0.9.42
Date: Tue, 10 Nov 2026 15:05:36 +0000
Message-ID: <586098.r5844091427@nixpkgs.nixlore.dev>
In-Reply-To: <586098@nixpkgs.nixlore.dev>
References: <586098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586098#pullrequestreview-5844091427
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I was looking for this some time ago. Can you add a `passthru.updateScript = nix-update-script { };` ?
