Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574322;
	b=qIOMmzU7bdvHDFCnhxfMHNrZIVytCZUC5L6s4GMehTMwUvaUt1FbO0krF0zbacVshV2f
	 VdLVVHVmzjbEF4gWg3uctOHuUYC/YTtAzOu8AAQrx0Ynp1/XUt+vJKbL9U89vtcfyBKF+
	 man7c2QJh18OUM6iDfH20rCEyFPE4OOoek70uuzsmwb/CQreEIVmKFjqcyJS+jbBgB0WI
	 nLzvMfn0JfUjRXfMQOi/AkY2GlKnD2c4iHC+iNouaNaF9R/dJsLh6l4SOM/XMuTGiwOyD
	 c/+gBpcqoRcgU1mHP5qLqFBFeqU4YrNbnMp4oS7NrRVdtiBMtjX3Mhob6UMKtr+65Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574322;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wpO+KZPe4d19GrctNlz7HE2KHg/ftU/PH5LBGkcLV8w=;
	b=3SR2Ig64LlqawwuuP6mEDm0gLiATvNrgoP6eh6i2MHX1zuiOqSpTSEfsvR7WC9skxTgA
	 AR/Y+5OsQTkrlQRKd55ZtULOiD0DIYctD9XVixDuTrD7AjInE36c45Up9uOnSvv+dDw6m
	 fA9Q4RKwrn7EoO2bxW1uF7RTPbeC246SKvYB0ttsac9HBWUscgIqNNUlmh9Ye2ilmTLz4
	 gT+KrloUSwj1TyMWEyeSPVvEpZ1+exPWsRUdZ3TJvIwKH0nV/SB5cp26zRbpVo6SteFVA
	 A6aePaq8aiWcq7kWF6BjkyFXY+OWyTWIMS1vrh9lU6LLfcbW9f7Wh0rerHt+pB0tdUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFMBHPLw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6098A606A31D
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 06:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFMBHPLw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDA501F000D9;
	Fri, 18 Dec 2026 06:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797574321;
	bh=wpO+KZPe4d19GrctNlz7HE2KHg/ftU/PH5LBGkcLV8w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TFMBHPLwLNx8y8vg8GsCqVvEhWUX1yLDk/TK9t8YlrxWhgFL5gAPzlP2Wid0jpxtc
	 8uwMd4gy89tHcShi70w6T+4tyRkWysjsvFniqb+gm8qOmkcowjygPgiMbuELV9Vh/Y
	 h2ofdv0Scv74Jov6RuSGKAg9KAWojbkVK8qjCh53sCxR9J2/vavaaZeBVi3MOaFP5/
	 gggiXBxtp0TASc/koM7No8Da/WWJw4IHWzkzcsY9QWOSRdU5AM7ka+aOLo4lpf+vx7
	 EJUZ95UoNH0vXFTzVb0o5F/4GG3S14txgQhfYyjH1GWoib5vFtLpVcsBzqVI7+JEsS
	 oFVQtC7oEW0GA==
Message-ID: <sashiko-outbox-276803@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf/arm_cspmu: nvidia: Fix TGT address mask example
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261218060826.419290-1-jiangtianfeng@linux.alibaba.com>
References: <20261218060826.419290-1-jiangtianfeng@linux.alibaba.com>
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
Date: Fri, 18 Dec 2026 06:12:01 +0000

> The TGT example uses base 0x10000 and mask 0xfff00 to describe the range
> 0x10000 through 0x100ff. With the documented comparison
>=20
>   (addr & mask) =3D=3D (base & mask)
>=20
> the old mask compares only address bits 8-19 and ignores all other bits,
> so 0x110000 matches too.
>=20
> The base and mask formats are config1:0-63 and config2:0-63, and the
> driver programs both as 64-bit values. Use 0xffffffffffffff00 to compare
> every address bit above the low eight bits, without high-address aliases.
>=20
> Qoder, an AI coding assistant, helped check the arithmetic and draft this
> documentation correction. Arithmetic checks are not hardware validation.
>=20
> Fixes: 3dd73022306b ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE-TGT PMU")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218060826.4192=
90-1-jiangtianfeng@linux.alibaba.com?part=3D1
