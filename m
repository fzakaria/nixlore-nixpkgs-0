From: "catuhana" <catuhana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] impactor: init at 2.5.0
Date: Tue, 09 Jun 2026 20:01:07 +0000
Message-ID: <530056.c4663531340@nixpkgs.nixlore.dev>
In-Reply-To: <530056@nixpkgs.nixlore.dev>
References: <530056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530056#issuecomment-4663531340
X-GitHub-Login: catuhana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This app actually requires `usbmuxd` running to discover devices. Should I also add a module so it both installs the app and enables the service?
