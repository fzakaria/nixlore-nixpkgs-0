From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove Mesa dependencies
Date: Sun, 10 May 2026 13:52:57 +0000
Message-ID: <518611.c4415453879@nixpkgs.nixlore.dev>
In-Reply-To: <518611@nixpkgs.nixlore.dev>
References: <518611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518611#issuecomment-4415453879
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those people should include llvmpipeHook in their build inputs, or possibly source it directly. That explicitly forces software rendering.
