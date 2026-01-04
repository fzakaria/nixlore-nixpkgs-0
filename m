From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 11.7.0 -> 12.0.0
Date: Sun, 04 Jan 2026 10:45:13 +0000
Message-ID: <454185.c3707963728@nixpkgs.nixlore.dev>
In-Reply-To: <454185@nixpkgs.nixlore.dev>
References: <454185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454185#issuecomment-3707963728
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the docker-machine-kvm2 failure is to be expected on arm because of  https://github.com/kubernetes/minikube/issues/19959
