Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798260451;
	b=Cv7ml32AgFi8+bowJZH8/a5MtmtYbVG+RSJaB/ks78CFYkiTZ1y164X/IFLFwTqDLUC/
	 YmBAcJmP8O3DB085O4WXQiraApjP3F6VSv50pqGuNAtnPTYqTkurStyEZ8Hs4O1a+BIvC
	 WX+Bb9uEMR+8AyEvh5wNI0fmUb/GaH41EOBcEpPAbD6WFMCBMYZwXYvkXKZtYxaqL5LrE
	 JdhDmkRBu22qaWCGxs3d2hMzyI9M2deu8e+ccRpFOEsK2cwCeP0T80wb0/XhZ/LWdkpl4
	 C020cW3glIegBy1wKfzqECfg3H1EodbpudCov9txOjjqVzMWpdW5R+W3FCSrvhdi/JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260451;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ARu+IeCfbXIwH0MHXcBi5m1TEX2fhK6J9yVCqzT1jhs=;
	b=PKKpxaPXOpiz/GUJ01XyS7SqlFWgXW+uG9c/E1K3CGLQsmoapbFjzgUZCjAcbp68CbR1
	 t+5KQvZUgwW2e4TDdLF21Oamgu23kOwkvW6PPwmdDiaQhFJV96iOhr3DcPG/r+IUzVbKP
	 iNH264vV1Hu8s27E/9JvA29Ef0YgchoNgvnEWB91LyJI/IrtMJLAL1hT5pBaQzLgJIKar
	 oR2m4e0nSJa1KiJ+YagBvVH+krOI6V2GeE2xRK0cg7PR7Nm3upQGt/o4FF3JNu1R6hNg4
	 m1W+u+VYThNmUp3XD8WCOnbSAY/0EtXKUxTiCyimGrwfXSVROpIXK7uwtxf1IdW/m6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BX9av5Jv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959BF606A31A
	for <linux-perf-users@vger.kernel.org>; Sat, 26 Dec 2026 04:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BX9av5Jv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58B391F000D9;
	Sat, 26 Dec 2026 04:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798260451;
	bh=ARu+IeCfbXIwH0MHXcBi5m1TEX2fhK6J9yVCqzT1jhs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BX9av5JvUoSFF/vgpVuHhaRVr+p+uUi/l+SW2IrC9a/R50jWOovvDI275Nl9zgz/z
	 28WIAwRB10iKwDD7wAuEoVuwzZjO6gHnlLhlLLEJMjWRa18uyuv+W9G7OYhfgGJu+m
	 146njPRxwPnkIyr5ZEyP4bueKWUscF4yxv7yPpu52rhqMa6tTrbZNGIuvGyVf0KhXP
	 EJUR+80PNjbuTpqomwuylwqVhbpCNaAanvXwX1uRl3cxkN0VSdq8T718UDh8MvYoIW
	 GfuI9HxwJ40tQVW9LCC188FU/qe+xEFAo9UV7PVqAu7Ffb4UAx0UIh+mjCVudmNB5F
	 pLKpM+PEIHgGQ==
Message-ID: <sashiko-outbox-288645@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf tools: Stop embedding source path via DOCDIR
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jeffy Chen" <jeffy12354@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <ay9FkYF8CcwF5J_6@example.org>
References: <ay8koSS1PXOMEbVH@example.org> <ay9FkYF8CcwF5J_6@example.org>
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
Date: Sat, 26 Dec 2026 04:47:30 +0000

> DOCDIR embeds the absolute kernel source path since commit 84cfac7f05e1
> ("perf tools: Set and pass DOCDIR to builtin-report.c"), used only as an
> uninstalled fallback when perf_tip() fails.
>=20
> Drop DOCDIR, srcdir, and srcdir_SQ. At runtime, use perf_exe() to check
> <exe_dir>/Documentation then <exe_dir>/source/Documentation (via the
> $(OUTPUT)/source symlink for O=3D builds, following tests-scripts.c).
> Installed builds still use TIPDIR.
>=20
> Signed-off-by: Jeffy Chen <jeffy12354@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ay9FkYF8CcwF5J_6@ex=
ample.org?part=3D1
