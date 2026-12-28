Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491066;
	b=fH/cfiRZ/hkhCc4hpF4wmK880FuDVYx3MQhwNSYjU1f6zODTLxhIlSKAnSGVK5qBIxmY
	 M0r2cT1F7q/57oCZK7gMWum9PMFE0CP64VebI6Tx7sbwm6hASUt2R0Ve8V7FrFCtEt4yM
	 hrv1IDVrQGXMdNLkK9ukv0SFOpDtqCipBEK3EQliW+62Nbmed5sF0ySoE3CL0iiUnkyLZ
	 ezbscVvFREo1xLojseta8VYABneN6eLig2YMbrVgAR2f/v4+p3KMUZJmx4/E/+pzqeamb
	 P2yfccX07nTB6buAWxGWfOw6FlfVRZwv+4bKZN9JM9NymMzBE4hcOhtRGjKiDmoFqRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491066;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EciyS3acTWo4iovNZXknv+l/dQaShBB1SI4QqHsR4dI=;
	b=cPVOrDLN3AcH8fCtOcm+wD2AjT/7Q1G4qHdr4B9MoR/Esp9B5lwaFtwjQIbpz++vloIr
	 SIsisFzaO/Se/NWIf7aw4oPM1BvyIST1+O6XKOSjqLjX8AfrlJQbAC4M5ToafInJhoLXt
	 uTh7wHgg4QEMqVyMvjqCXpCJ4yQAUDW6R2bxqvd1fgxbIqSTwNs32hilE3Uw3u2qz75LU
	 iyhM/J5+ILQeLkJpMH0EGt0rZCahzZEI1O0/J/9HmribWx8IKFAdJdQoGFLmr2wgNEEvB
	 kovuXwzKv52MBe+pPvW4Jbn6zF3ISmZrrbwCmyEGjiHwnjXaQrktSqL9quZJfpcpA4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuECGPXH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283EF606A684
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 20:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuECGPXH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABBFE1F000D9;
	Mon, 28 Dec 2026 20:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491065;
	bh=EciyS3acTWo4iovNZXknv+l/dQaShBB1SI4QqHsR4dI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WuECGPXHNsH+qz2PDZojGXoPLibQ8S3IOxLg+uIP5z5KKP39Bf6Pextd4h66nMtJQ
	 xN81c31RJkfraz1Vdi01lcaJlPQuZOsxELrUCJj6ktPOpDdF2CZezaky3MLgkX5QFa
	 UOtecxHvUWCRI4weQF6eBKZqSmtSVuLfjmNeNuk70V1huWhv9xubWoR8WlMCM3s3Uo
	 4Hp5VkheX7fzYluf9QXzv/ECEN51mnA8ncr9h7qV6bDFVIuXyCMWDKd3AFS8lA1fQY
	 GRahWCPWmdtgr6bP0sYNtDT6hWhykpk72h1m/7e4sUUdmysZW1cAOkbQgDyt6doorR
	 sA6MmNOo5R7qA==
Message-ID: <sashiko-outbox-290858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/8] drivers/perf: riscv: Fix various issues reported
 by sashiko in counter delegation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atish Patra" <atish.patra@linux.dev>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
References: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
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
Date: Mon, 28 Dec 2026 20:51:05 +0000

Sashiko has reviewed this 8-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-riscv-pmu-=
cdeleg-fixes-v2-0-b89216655b07@meta.com
