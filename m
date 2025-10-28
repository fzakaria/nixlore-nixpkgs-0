From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-credsubst: init at 0.1.0
Date: Tue, 28 Oct 2025 11:39:54 +0000
Message-ID: <456232.c3456031609@nixpkgs.nixlore.dev>
In-Reply-To: <456232@nixpkgs.nixlore.dev>
References: <456232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456232#issuecomment-3456031609
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @qzylinra! I removed the `with` scope and referenced the version recursively.
