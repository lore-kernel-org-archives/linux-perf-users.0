Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162864;
	b=XuQE929pxHbaRcBuDTqzCRx5U/kEQSok9lAIt6LJAlGVW/iqi9TQt0JpEAvo8Kipjik+
	 XSgG5IF3QN9zDFppET9OWGXNiMq5C9eTs0il/3R1hfxJBwqoc78ul1kZafo8m8tU+qWyB
	 GpE97C4V0M1gRH6AFUVc+XBRi5k+ThUikWG69AHk6eQhjVMNl0uyVjRSOuxFCjJypNLWA
	 aMpI7si6MBsjG/dzudnqcIp20r6Sc9FtI8Hy8Yghn8iYE5sjLG2T3h5DdN3okGjU5iAcR
	 CFKqxaDYqrFApgBbp1VIHpJaQGvGbDjZ5qekH4CTzXmSnAj2Bf1bf+N4ojNSwJnJTFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162864;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j3IZ7BvzUWf9hr50beHeiesyzw/zQXo7HCFxfJsw5yY=;
	b=lszd0Ap9vAMaKdBIedmCTL/JdniA1fGPb6slsSQYJZp1+ZxdklreOx6KqCSv5mxur/se
	 toLFAFFQF9vdhEVq/BYhVjZRmvyoO2Pke/7Gpdt7xORitxenimcst10vm3VBq6M0TcS+/
	 jwoMu6kLEqIRC8QXE9PtKlrMMAFGbhbrUSElRHir99Y1CHBiM1hk43Ts58HR+VUhkFWHo
	 URxmubX2yD1pfqCVpehJIyHzx0KF91nOwOz5vKJanwJJJHNZI2xMAK1JS6RQexDREMdCH
	 qxsLXKsUQLLaZbxN1jueNjylYlfaGM51M8kI6P4gOazsY8GIJzAEbQK93stHvCWZdQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b060uDNA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0F7606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 25 Dec 2026 01:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b060uDNA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B75F1F000DA;
	Fri, 25 Dec 2026 01:41:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798162864;
	bh=j3IZ7BvzUWf9hr50beHeiesyzw/zQXo7HCFxfJsw5yY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b060uDNA585Fq4Hvspe+k8I8003cHDHFGKLPoOo/wG38SMWAgH8dihrF8tRuwZ+s6
	 YNnVCGjWWZxs71S01odykJy4L29Shau4v3iPOTUjhR8TPdKfnK+UF5kxVG8UJZvJfD
	 a1ENLvNAiJrd+SeR3SX/HfUxdnkd0PyKjap47rqWNFGtvRvyM1lLAaaYQffr3TIq83
	 ALsVt2nXqlWtMMi/F91jtaAeWliL9GLo/kX37vlhmS79BEJcStllM3Rpvflk3R8jyE
	 QHvIyBBvkrjIaVxYjh6Axzo/eljX6AJZcJiwUEypKDz+u3M45KWVSe4o+o3vdmIVFG
	 +FJdrwbB/qOFQ==
Message-ID: <sashiko-outbox-287826@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf build: Allow NO_LIBZSTD=1 with shared libelf
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitrii Chervov" <fary.ru@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261225013548.2599790-1-fary.ru@gmail.com>
References: <f58d85a2-07a5-4ec6-b4c3-662c2e78fb60@linaro.org>
 <20261225013548.2599790-1-fary.ru@gmail.com>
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
Date: Fri, 25 Dec 2026 01:41:03 +0000

> When libelf.so depends on libzstd, disabling
> perf.data compression causes the build to fail:
>=20
>   $ make -C tools/perf NO_LIBZSTD=3D1
>   Error: libzstd is required by libelf, please do not set NO_LIBZSTD
>=20
> I discover this issue while investigating an
> unrelated problem and testing different perf
> build configurations.
>=20
> With shared libelf, the dynamic linker loads
> libzstd as a dependency, so NO_LIBZSTD=3D1 is not
> an obstacle for the perf build.
>=20
> Keep the check for static build, where the linker
> needs libzstd to resolve references.
>=20
> Fixes: 44b44ffd5dce ("perf build: Minor improvement for linking libzstd")
> Signed-off-by: Dmitrii Chervov <fary.ru@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225013548.2599=
790-1-fary.ru@gmail.com?part=3D1
