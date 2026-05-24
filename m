From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netboxPlugins.netbox-lifecycle: init at 1.1.9, python3Packages.pydriller: init at 2.9, netboxPlugins.netbox-config-backup: init at 2.2.2, netboxPlugins.netbox-lists: init at 4.0.4, netboxPlugins.netbox-security: init at 1.4.5
Date: Sun, 24 May 2026 23:00:59 +0000
Message-ID: <523753.c4530437838@nixpkgs.nixlore.dev>
In-Reply-To: <523753@nixpkgs.nixlore.dev>
References: <523753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523753#issuecomment-4530437838
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What should we do? Creating exception for these tests seams to be a lot of work, mocking all the broken functions, seams to be very tedious as well, especially when they change something in the future...

Can you exclude files or entire directories where those tests are?
