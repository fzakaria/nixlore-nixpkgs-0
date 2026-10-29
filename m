From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk,-notification,-ui}: modernize
Date: Thu, 29 Oct 2026 02:13:25 +0000
Message-ID: <580322.c6485994943@nixpkgs.nixlore.dev>
In-Reply-To: <580322@nixpkgs.nixlore.dev>
References: <580322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580322#issuecomment-6485994943
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the update script, im not exactly sure. At the moment it's fine, I usually do have updates in gpu-screen-recorder as well so most often everything updates at once in the flatpak as well. Going forward I'm not sure if that will be the case. gpu-screen-recorder itself is almost feature complete and it's stable (despite the large TODO file), while there are many things I want to change/add in gpu-screen-recorder-ui that are completely separated from gpu-screen-recorder functionality.
