Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071798;
	b=RrJgOPGSumJG6U/jkkphfCPU1bvuEhKYB3OK1p+tkVfrIKKf9JlQfifUpsEoIZNEbFuQ
	 eNXzDJId9SN9JXH5iKcf1EivKf+FEl5AW3df4TgG2xdapuV3T57KiATTwQ+BhvhARaqct
	 AKklNnL26Jp03Mlxe2SvO61AmJ81IX44UeRBeMnkveHgqxm3/NqWY0/UsziZBo/jN1GJ7
	 5wTXoOcRdPxfPpStOChSIIBDMLegJJWMLPDYcXiT/TM5MDLxyleIwa5lEv341giQdoQuv
	 00sSq1j2kfAF5IiNYjYyAgx0JX10gQJPrYx/pH1DoFnvYVAD/NVeb/cYIF/qnV6UTbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071798;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/CcYsavw85H1CSm4ytKQkma0K/XceUlCmFr98JOa8qI=;
	b=ZYgkaVyAWsepNTFWMVYIs/3GR0zTd4w70ZR8MI3q/YCncpjNdPtsqRQIKjNJQSnWCT3E
	 GWHflUvui/02RR7XT5xeav6YSinJ++lbmgoAC90BLXkZlaXLe7nL4DdlcLseHGIVVeYsF
	 tmd2OWZWoZ5Ur3JmM+dE1tOYFcM18nhZQpxyWZs01C8GhSP6iWlAf6A21LSAdSuFujEMK
	 FB5wilDAGOqW6bIcv4Dm0grvxeyr9Px1iUw2s86yq3hgv8eM74L7ieHlBi910nJpb2OnE
	 H92NbF0r3RwS4spDmSoqS6pSsWPzDtCvr6N62WUtQToHWe0I/Qa37zmXm0DmRtdrVQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvioqxen;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10360606A31D
	for <linux-perf-users@vger.kernel.org>; Sat, 12 Dec 2026 10:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvioqxen
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8487D1F00936;
	Sat, 12 Dec 2026 10:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797071797;
	bh=/CcYsavw85H1CSm4ytKQkma0K/XceUlCmFr98JOa8qI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bvioqxenFz7u33A8ngiI2V+ZUHNHWLPkYrk9s7AbaBOmO2YivRCif9NaqCTNtdnUa
	 izmVVMpoFlToYTZZcWOakm6rsRrdi4Mdafn6G1XwBiYLL2wqZ8hsdKY7zJjhD9skyV
	 Y/+jwmA/On7sxA2zyeuR/9i82BXwMUhhWou6EP19KqqHdKq9Uc9VZdL3eGMxOpOeeb
	 1M0YCmlylwjVlU4v5zZbFkKjHvo2tVZ3WiU3rgfpjTdl6H1io7UsyWd+JxgEm32blt
	 yXcvw1oqeb+n5BLg4kwj7tFoAwbFMdJ2DowBCsk9FOiMI6UM6pea3V7p7SDMfIXFUK
	 0p9nLTm01ISlg==
Message-ID: <sashiko-outbox-265399@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: Keep context pinned until owner_entry is
 linked
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pavee Zheng" <pavee.zheng@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261212-patch-fix-kern1-perf-remove-on-exec-v1-1-6c8875d3c872@gmail.com>
References: <20261212-patch-fix-kern1-perf-remove-on-exec-v1-1-6c8875d3c872@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 10:36:37 +0000

> From: Pavee Zheng <pavee.zheng@gmail.com>
>=20
> perf_event_open() holds task->signal->exec_update_lock until after
> event->owner_entry is linked onto current->perf_event_list (as fixed for
> the direct target-exec race by commit 4aa81df6bb45 ("perf/core: Fix UAF
> from remove_on_exec with perf_event_open()")), but still calls
> perf_unpin_context(ctx) before unlocking ctx->mutex and linking
> event->owner_entry.
>=20
> Once ctx->mutex is released with ctx->pin_count =3D=3D 0, the target task=
 can
> concurrently fork() a child that inherits the event into a cloned child
> context, fast-swap contexts with that child in
> perf_event_context_sched_out() via context_equiv(), and let the child call
> execve(). Because the forked child has its own signal_struct, its
> exec_update_lock is not held by perf_event_open():
> [ ... ]
> perf_event_alloc() alongside the other list heads.
>=20
> Fixes: 2e498d0a74e5 ("perf: Add support for event removal on exec")
> Cc: stable@vger.kernel.org
> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-patch-fix-=
kern1-perf-remove-on-exec-v1-1-6c8875d3c872@gmail.com?part=3D1
