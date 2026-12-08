From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rccl: add rdma-core to runpath
Date: Tue, 08 Dec 2026 12:05:36 +0000
Message-ID: <597498.r6240090112@nixpkgs.nixlore.dev>
In-Reply-To: <597498@nixpkgs.nixlore.dev>
References: <597498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597498#pullrequestreview-6240090112
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, looks good to me.
(I searched the code of rccl and verified that it dlopens these libs)

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
