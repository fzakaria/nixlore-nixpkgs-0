From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix CUDAExecutionProvider loading error
Date: Tue, 30 Jun 2026 21:41:32 +0000
Message-ID: <536479.r4604278816@nixpkgs.nixlore.dev>
In-Reply-To: <536479@nixpkgs.nixlore.dev>
References: <536479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536479#pullrequestreview-4604278816
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I'll start the testing and will get back to you ASAP.

Did you try to use `fetchpatch` on the upstream commit? If it doesn't apply, then sure, let's keep it vendored for now.
