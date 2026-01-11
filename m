From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] onnxruntime: 1.22.2 -> 1.23.1
Date: Sun, 11 Jan 2026 23:03:48 +0000
Message-ID: <450587.c3736244289@nixpkgs.nixlore.dev>
In-Reply-To: <450587@nixpkgs.nixlore.dev>
References: <450587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450587#issuecomment-3736244289
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed the compilation errors by picking [onnx/onnx@595a069](https://github.com/onnx/onnx/commit/595a069aaac07586f111681245bc808ee63551f8)

Thanks for your help. That's what I was trying to. I got to the compilation to work, but the linking was failing.

However, with what you force-pushed, the compilation fails again for me.
