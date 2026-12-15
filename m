Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327689;
	b=N9yYTzLUoVKjaFfUuh8eJe1a1UHjdiKWWHgpMDkWVdlPqqWieu1nfFEBx9HJ0t6RwUBF
	 cipHJTlyqzv4bbYHTbpSdbDloTl1vGzRzObP1/jnDZcwqoDhuHQGdXOLQK0v9pzatg67D
	 XM9dzx4GK7wANLPkLRezSP9rPvBhwiZUgvHvvzYsXNMrfv6ANoL61Da0V7WwL7oLU1mAo
	 CQOSgZZcgKZ/+nbfnvhy5nmY+JMbXCVLt8ahWgWTPSKN8BmVgpcEsu5uTrRyL4V2RgoJq
	 +dsSrh0ntjwefBbI9V2ljDUnNljDAgv/9OR1i/n2uAFkHC7eNI2z/Hm1u0ja3TGbqMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327689;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CfmKDPmLNU/xK4p2xd5GQrRLUeiVYZYsTQoeaz7a1NI=;
	b=PTOf+IfX17MOHR1/HLKyKlYZ7/sgL82XVTcObZI3+2DRKgLW8XmvOjt0DCrAmanq5z3i
	 00HTrptGKxRxODLBFzLqay/mV6v9BZxMBG7kfPYzsN0I3t402rMc8Tw04mIMjBTtCy4Bn
	 ZkH3Z/IYqPu8137u5hBR0A8Qj3HJa9gDxXDn4xQJ8891lwJAKJT96JwVIvpv6X1COe/5z
	 i2kL5/D4N3E7X/XfOqFNZYuishKU69vxAQrw0/+NZ/ntsGbRJYHhwlsZSluIoGOzy/IFG
	 aAfrxA7YvFRXCz9UE1/QBPhanqnIOWqkjStUljXKG7fbrpb/y+5aKzhA0+8BtC0Odjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ae5+Ok9s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF15C606A326
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 09:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ae5+Ok9s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FCC51F00936;
	Tue, 15 Dec 2026 09:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797327689;
	bh=CfmKDPmLNU/xK4p2xd5GQrRLUeiVYZYsTQoeaz7a1NI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ae5+Ok9sNZoMh/8VXGazdiZsKPXLQi5baETPM2jycDFzNL+t3rrSmgt1Zsr5vnYy4
	 zuEmOEbyqOoUCpvPsy+sgVYJwiKa24oeu8ZsHGFQZ+KyoqSIczgHzSaQ9NLX6Y065G
	 m+C2FbjX2Za4xqs5OTsztakacDhaDF4Hgf9diOVCULnQp8/t83aJMN5GZ58myuMyXD
	 1i0IKrzEcz64eJor5FsrJpfnaNjw2PApxL/5aVB0BKO37uJQqsC+xD2t+e/vWKQmGd
	 PqhQpj7prU9itnSpmDBKeZxRC98Qa30vvBjHCEBXWmsN5FA/gz9OmNHjSCnH2Z/13A
	 i9YlWuRpHGrOw==
Message-ID: <sashiko-outbox-270320@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drivers/perf: riscv: Restore SBI PMU fixes lost in a
 rebase
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atish Patra" <atish.patra@linux.dev>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215-riscv-pmu-restore-sbi-fixes-v1-1-c4fb790358e7@meta.com>
References: <20261215-riscv-pmu-restore-sbi-fixes-v1-1-c4fb790358e7@meta.com>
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
Date: Tue, 15 Dec 2026 09:41:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: riscv_pmu_sbi: commit message states 0-56 instead of 0-55
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] perf: riscv: wrong counter base in
  pmu_sbi_start_ovf_ctrs_snapshot() [1]
--

commit 915132a05e98455d2666f28a1d307a8527f66da5
Author: Atish Patra <atish.patra@linux.dev>

drivers/perf: riscv: Restore SBI PMU fixes lost in a rebase

This commit restores the 0-55 event format attribute for SBI PMU, skips
empty counter-start SBI calls in rvpmu_start_overflow_mask(), and removes
a duplicate riscv_pmu_sbi_available() macro definition.

Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org

> 1. Restore the widened event config space for 0-47 to 0-56

[Severity: Low]
This should say "0-55" rather than "0-56" to match
PMU_FORMAT_ATTR(event, "config:0-55") in the diff.

[ ... ]

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index 546f0912412af..d0973adfddf2c 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c

[ ... ]

> @@ -1427,6 +1403,8 @@ static void rvpmu_start_overflow_mask(struct riscv_=
pmu *pmu, u64 ctr_ovf_mask)
>  	} else {
>  		for (i =3D 0; i < BITS_TO_LONGS(RISCV_MAX_COUNTERS); i++) {
>  			ctr_start_mask =3D cpu_hw_evt->used_hw_ctrs[i] & ~ctr_ovf_mask;
> +			if (!ctr_start_mask)
> +				continue;
>  			/* Start all the counters that did not overflow in a single shot */
>  			sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START, i * BITS_PER_LONG,
>  				  ctr_start_mask, 0, 0, 0, 0);

[Severity: High]
This problem wasn't introduced by this patch, but
rvpmu_sbi_start_ovf_ctrs_snapshot() [1] passes idx * BITS_PER_LONG
instead of i * BITS_PER_LONG as the counter base index to
SBI_EXT_PMU_COUNTER_START:

drivers/perf/riscv_pmu_sbi.c:rvpmu_sbi_start_ovf_ctrs_snapshot() {
    ...
	for (i =3D 0; i < BITS_TO_LONGS(RISCV_MAX_COUNTERS); i++) {
		/* Restore the counter values to relative indices for used hw counters */
		for_each_set_bit(idx, &cpu_hw_evt->used_hw_ctrs[i], BITS_PER_LONG)
			sdata->ctr_values[idx] =3D
					cpu_hw_evt->snapshot_cval_shcopy[idx + i * BITS_PER_LONG];
		/* Start all the counters in a single shot */
		sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START,
			  idx * BITS_PER_LONG,
			  cpu_hw_evt->used_hw_ctrs[i], flag);
	}
}

After the inner for_each_set_bit() loop finishes, idx is BITS_PER_LONG, so
SBI_EXT_PMU_COUNTER_START receives an out-of-range base index and fails
with SBI_ERR_INVALID_PARAM, leaving hardware counters stopped after the
first overflow interrupt when SBI PMU snapshot is enabled.

[1] https://sashiko.dev/#/bug/linux-ec4ccfc3-3d0a-41e1-a2d6-2b408b233e63

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-riscv-pmu-=
restore-sbi-fixes-v1-1-c4fb790358e7@meta.com?part=3D1
