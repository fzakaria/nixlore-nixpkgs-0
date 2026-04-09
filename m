From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysboard: init at 9.9.9-unstable-2025-10-23
Date: Thu, 09 Apr 2026 15:58:53 +0000
Message-ID: <505159.c4215632793@nixpkgs.nixlore.dev>
In-Reply-To: <505159@nixpkgs.nixlore.dev>
References: <505159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505159#issuecomment-4215632793
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! Comments addressed, and I do believe it's Wayland only. Iirc it uses a Wayland protocol to create the layer and doesn't have an x11 codepath.
Also changed title to reflect version name change
