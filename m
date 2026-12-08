From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.2.3_=E2=86=92_10.1?=
Date: Tue, 08 Dec 2026 16:51:38 +0000
Message-ID: <563157.c7524156789@nixpkgs.nixlore.dev>
In-Reply-To: <563157@nixpkgs.nixlore.dev>
References: <563157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563157#issuecomment-7524156789
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To give a bit more color for what I understand is going on, as a Vega era hardware owner: At least gfx900 and gfx906 *used* to be fully supported on ROCm. Then, AMD decided they didn't want to officially support them any more and stopped testing them. But they did not actually remove the code. So it's kinda like... if you can get it to work, more power to you! And they might even accept community patches. But they aren't going to spend any time running down reported issues on their side.
