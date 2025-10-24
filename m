From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: merge with `ghostty-bin`
Date: Fri, 24 Oct 2025 15:44:49 +0000
Message-ID: <455142.c3443798500@nixpkgs.nixlore.dev>
In-Reply-To: <455142@nixpkgs.nixlore.dev>
References: <455142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455142#issuecomment-3443798500
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC there are some problems with `.override` not working with `callPackage` that stopped me from going down this route for the first time, but I'm not an expert on the topic and I'm not sure what to do to avoid/fix that
