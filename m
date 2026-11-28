Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795872414;
	b=r7W+TjEosWCuBS8IcX83JdE6GJrVMWHkBrhvoxIP/Ps4yR4fzHCbnwqY7gXSOf/UG5BT
	 5HkJQWVN3ABp01E7E+7W/DD+pm1Vg3PsodUHPGf3IrM+u1DYnE+ch1k6Ojhv281U9V89c
	 pTncy8Gtyq7oTflvhv1TAasP4jj/maonTTqWSmKA1KB17alw0p39HWjrK+6eT6Ldzpf0H
	 fhjaUm0XWjV+AcYAdg7M418XeDOsAgDl/SLPGkojtY2rzWHvrhWpfqdS8xrJ7LyRLXDdX
	 CcBqBehy+pvJSykddku2Ko3TuTazoXwWMkK3rWNhnJDFxJMuorfp4gDi5T6rkneaR3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795872414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wfaWQobGHukPmudlS+Ue1iNmccKvbMVcf8Hzy0R2bRc=;
	b=Mp4yryZBiDJnRkwyWUxu/6MaYvJOPFPq7vqW4W7mYgCnFMHMc1rKEsICAKty1Erp/D1p
	 5vPLU3WkxRp5pQtiRtlaTfut8eY1imRR0f69IHHGGW4dTdvVEbERvT69e/i2MhEl1ofLN
	 NAfRjlhSPOM8JHX8segKu8p8Wy0/3+LNCnKgi3KZwQgF6Icnuzz1W/y7oay1H1nQC3meL
	 +KHtUm3+eXrTnWmDNQWnAy1MkQAGvMc1megyXA+QttyfLBd47FgPseXO01KxBgNQ1VuM/
	 yjIQftFJ1JGTPy99VFHLgmZw7B32FG33P+dLWGgMzYVDLlLEoQKjfB1k4C+ilE9197w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ayw6O8wR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 418AD606A31F
	for <linux-perf-users@vger.kernel.org>; Sat, 28 Nov 2026 13:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ayw6O8wR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADD981F000C1;
	Sat, 28 Nov 2026 13:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795872413;
	bh=wfaWQobGHukPmudlS+Ue1iNmccKvbMVcf8Hzy0R2bRc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ayw6O8wR3OI04trNKt2AZsDu1OYGMyn04RThPZA7bAl8yj4HNBz3VCL/geYWe39DL
	 z6E99rj3YyGAmXYSqS2m/FSHr7ayW2rXwX9bV7ddAeU0NiV47iWl23zPCGPNsFbmCh
	 K2a/zo7IZobOTQexgBDdBcCI5BC5VHmh6JTnmkF9zkioMXrSzlhgcUZbSt3o5bdfac
	 ksoNMex90ZZ6MxxvtaIozohwjKkm0mB/ll6ev1ve2xF9nzjlMqrazYkgr5/W0CH5m6
	 +LrmgrxxhdaqZ9iIrFIzN5EbQftKWTLEy6VcN1bJGmUL6tP6WK+hnXAz+r/vqvVUks
	 PwJYXz6yANzHg==
Message-ID: <sashiko-outbox-238723@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf: tegra410: Fix C2C PMU init error cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261128132359.2246185-1-jiangtianfeng@linux.alibaba.com>
References: <20261128132359.2246185-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 13:26:53 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

> If platform_driver_register() fails after cpuhp_setup_state_multi()
> succeeds, the dynamically allocated CPU hotplug state remains registered.
>=20
> Remove the state before returning the registration error.
>=20
> Qoder, an AI coding assistant, helped analyze the issue, develop the fix,
> and draft this description.
>=20
> Fixes: 2f89b7f78c50 ("perf: add NVIDIA Tegra410 C2C PMU")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128132359.2246=
185-1-jiangtianfeng@linux.alibaba.com?part=3D1
