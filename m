From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilinos: 12.12.1 -> 16.1.0
Date: Mon, 27 Oct 2025 09:39:34 +0000
Message-ID: <455656.c3450345740@nixpkgs.nixlore.dev>
In-Reply-To: <455656@nixpkgs.nixlore.dev>
References: <455656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455656#issuecomment-3450345740
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, effectively this package is only used by Xyce which requires a specific version of trilinos. It was not updated to the latest for this reason. Please reverse the commit!
