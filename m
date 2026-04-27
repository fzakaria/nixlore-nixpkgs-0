From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: Add Canokey and Ceph support by default in the full QEMU package
Date: Mon, 27 Apr 2026 21:32:13 +0000
Message-ID: <514045.r4184325667@nixpkgs.nixlore.dev>
In-Reply-To: <514045@nixpkgs.nixlore.dev>
References: <514045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514045#pullrequestreview-4184325667
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

If I understand correctly, this will not be in 26.05 so the fact that release notes say canokey support in qemu is not enabled by default is still correct?
If so, then this PR looks good to me.

For reference, here are the reasons canokey was not enabled by default: https://github.com/NixOS/nixpkgs/pull/504226#pullrequestreview-4046955996 I have no personal opinion on the question.

Reviewed-by: symphorien <symphorien@users.noreply.github.com>
