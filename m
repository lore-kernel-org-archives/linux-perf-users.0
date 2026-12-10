Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882498;
	b=vfIKn1gwm5dKfXbR1ulY/6p7Us883TRS1JFteNb7igQ2NsR5rN0im6T7IWS8z8unxp3h
	 BHnPhmxTAo46cVGG8qOD5ghFGlIfWG/GmJFNU1ZTHTNrodm12EjYBiCrDUUlWKLCZakp7
	 N9IjoJl7fuaXuRxvEMkBh07Gdvx6YQFSeO+/DAn0WBSqqBFSKJAXjbYgtKUpj3YdxJ3aI
	 5sxAw25v9ASmoxKDvVEP7UQAPxJJRkDq2CZqKvsXXVhGjRMePTXrbamtVMBfOiGlRMUvQ
	 cNwqpcVHeNa+mEOyaT5huAmeAbetFgUvuFBMeJzEy8yYFi6msieEfgUXJvt8klQbtyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N7sBkMIJXoWdbHhXS37h6QejBQt8S+dJpfpj0PVIztY=;
	b=uL7Vcb4IniKfjwRdHedDDbutKAeurOleU7WRqFu7wV1GdNA4SSMMM5o2dqWjQOK04/pS
	 YVY4aO4vGgSeLMKX6WjAeeASLcJhSRzrB32VGYZRpoL06+staMo3Mz7er2zASY3RPVDBU
	 szmx+JIg7rY0epTGEcg8YOFeLcI2KSwY7DVe3XcqRBkyPRGegDFRoWs1twnGuZWvwZKKq
	 ESr1LBlCgORDBwdoZzplcgaKYHiNhGgq0C0hxsdn4QcG/7+ooQVAeUUCTVrWjygaXlmNF
	 NZSsDj1pu3oacNd+T8auIZBzkuSmMc3xcPupCFD1lFD7jATetvuk36vwGQZyMcuujtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Su255yJ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E2F606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 06:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Su255yJ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71DC51F0092B;
	Thu, 10 Dec 2026 06:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796882498;
	bh=N7sBkMIJXoWdbHhXS37h6QejBQt8S+dJpfpj0PVIztY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Su255yJ8/0H6hYv9Ige+ZIzvnR89HF10tKWKSCq9a2zACZtQgP3GtPhUm9hPB0pVs
	 2wPjLWhvO9gywuBrMX/YX0nyrLbbCN6Z5BVbk0HUT9rM9sKSZ7VFbSK+ECuZ7dMTZ5
	 1jyIjsu+PqPRbwC6ZPqrgbzhRl630C2Ix05m5K3Pza3zzVCKMUDev0t7mgYzRP7Zdr
	 hkBRSRY5BQx0sjAbiN/lb4tRwacF3QlEgFb4eza22LZlHELeoDX8WuNZGjktgbvGQm
	 W2anpVZS/pImi21SPDX4sZnnWXSjqL1Q+YH2c7tiJEaSZ8lDp79ElQhfHyBWGmicox
	 axTjbzmcKt9Wg==
Message-ID: <sashiko-outbox-260291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drivers/perf: riscv: Fix crash after PMU driver
 unbind/rebind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunhui Cui" <cuiyunhui@bytedance.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261210055041.60488-1-cuiyunhui@bytedance.com>
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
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
Date: Thu, 10 Dec 2026 06:01:38 +0000

> After unbinding the riscv-pmu-sbi driver and attempting to bind it again
> through sysfs, a subsequent perf_event_open() dereferences NULL in
> pmu_sbi_ctr_get_width().
>=20
> The built-in driver initializes a single PMU at boot and has no remove
> callback. Unbinding therefore leaves the original PMU registered.
> Rebinding fails with -EEXIST, and the probe failure path frees and clears
> the global pmu_ctr_list still used by the original PMU.
>=20
> CPU PMU drivers generally do not need manual binding or unbinding. Set
> suppress_bind_attrs to disable these sysfs interfaces.
>=20
> Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU e=
xtension")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210055041.6048=
8-1-cuiyunhui@bytedance.com?part=3D1
