Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797935929;
	b=YICYXYPhlihu92x06Ev1X61z9cdTu0toIrN/J6r7k3cVMYBA9/8kU+rcXyx89WDTs7CN
	 0YYF2E7qL56b3i5NGW/NRgU4Y/kRc3ZmOw79J83jgI/rvZH0TbneR3HSSBIUZ1uldvkx+
	 AY1qJ8dJ/iHtRqu7JYwF3R3mu9AoebyyQnJNPxhntX2BBR9Ap7UBx8QyDAuccHO751ojW
	 KcfDWfAnwJmv0Ih5Q+wlEpNVR4SiHYQKmK1C3hE4un0V2cpCYXjeKt+aQxA9ZaYnKy6M9
	 z/nA/rkziikFY9sCqaRVA1v/O11xVFp8xqq9Lx6FWcuQ+R0ZMiviLftdwyP26GyqfCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hGuWE2CdXabJJXLCgkH91eXSr80XxcJ6ABGw5WJ56Bs=;
	b=2bn9sZlfPLuT0kjFcCY87G7Mpr9+eOfQRGKEt6nxJfjQrstfNFYR8hOEVsHhCtJNw1Fo
	 as98Rq7VHqo7uK6HK7HwUqYOsZDNSbpsq6GCWVu7gzqaZuR6+hOpkJRdMJQSTgaB0i3WL
	 ovnkRZlZtmNh7b5KycGIbW3NWC1fC9fUbJtFvThvNxHKKx4fG84AWsG6cZbVP9ti4+XNV
	 OeYqLxKX/067s4QHaAeTR6izDczLUm+NJUVSp1vHZBX1Evo5pdBQq2pOgEIn5YABXv7Gp
	 LbuNDfwMW2RS83iFC8eRKkgpjhfVlBCTeVFMX9A13JTXO7piEcSceffItF315d0l1hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=lQO6vOUT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C59606A333
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 10:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C59606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=lQO6vOUT
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-866259bd6eeso453046a34.0
        for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 02:38:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797935928; cv=none;
        d=google.com; s=arc-20260327;
        b=OxYa/RuU3xlRmkoKBNS+7T3lRywMQoB8VuW722SS8A1eqY7zhFrdZmaZ0iORonrn5B
         D6ge41gnt5Ynoo7aPFTaALViNubQJBSgg/mITBWvr8Op0AhNI3yKWwevdH2wIxZV0Iky
         EggLTiWRLlxqK5VfMCFmTNe/gaiDdZ7sCHAlaqo2p9eljVg1cfrlX/3Q8AfRF6UyJ2DT
         5SnwdLjV04ClCH7fhKr1zA1QJy/BVQhl0+zt9fFGPCTe4Fo9+QOVWQQVCREcSMla4CCO
         1zYe/T275OH/+L5YW1+5HabgwcFOAtv7lBQAUXuvFRzitNkBzqDLF1lpTTXpLrOLi+Cz
         6MQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hGuWE2CdXabJJXLCgkH91eXSr80XxcJ6ABGw5WJ56Bs=;
        fh=FxO1Lmj++wFAjwHTr9Es53IXQIUZ1kmG+Ok6WHg1tM0=;
        b=nVdRBwRVcjMd/UG68H/B6BaSkTYe4WzOY/wrJN/d9msHNQ0vHcCKeGVk7zK456FtZA
         UWc+nmeEHRytZYZ6vhY4emV74mbDPCrkgqRSnnXI58qcbvunnclYv2m6oXY+J22Oe4g5
         C/1CgteYLvCiRGwQzsR2t9DTPirngN7M/yKxhiT/nwg6wBeRFHbpkraqBBqQhU9iDdyU
         xHO3FWM7D4kIGRFBDzD/oWq5TDj0B6O9mHDYk10b+r+hrbjpu+bjKhXKFo9HVUW1/4qo
         UIyQWPME8jmxEWhVHbSyehCst3zvQfeKrUCPR42Zznc52afUeL9BYdt+FiT1wIWQjq0o
         WsGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797935928; x=1798540728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hGuWE2CdXabJJXLCgkH91eXSr80XxcJ6ABGw5WJ56Bs=;
        b=lQO6vOUTFbw+o0+GqlRMi7wBDAnk0glKzpsup7zAGorOIJ9ZP827VaCjtcW+AHZ1hB
         gvIEDTvQb4xBIEn0wZiceCn6yw4lvp5vmvjCRiDs+KlUndAwD5zw04HN439QvjZVvPPV
         Ons5sPa2OwadsaodE0jLEb/48MIQh81vEgM3tu2fJ1tsNWfobdEQcm30w7F1Pcx6XrSq
         I7yodiqBqKGP8WdYbiR8jBH39r37KVYQAKU8avni+rz49sbmKge+eSf/o7moh7zRY9CP
         h44LsAu48mh8tZgsC+zs4g9TLSKxv3lwHHOW4cUkF4k3+HIwvD3t5emUVmRXWGJHuBLY
         tBBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935928; x=1798540728;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hGuWE2CdXabJJXLCgkH91eXSr80XxcJ6ABGw5WJ56Bs=;
        b=i1Qs74h5Qa2GdOdar9QJcftmbgtGYripOxYELWkKUGZ5rAIIzwjjFHavFhCnvwkaNZ
         FL2v0vI9J0F3xaCVHxKk8QR+XJ/ppQ3nz90v/3jMRo7HcmEEpDFP5Xkv7aTQsMRWFwMv
         IXWd+J3Nwf247cBq71sCxk2X0EDZjHKxFKb2hnItTpuYCbHqY8HAX12eT6wixmkPXVfV
         3/KDNBDjGajvokT9ywECmB/foSb2k2U1CvmSUvOGpDRDGt0rn50rYHN3Y7gm/+i4wA1F
         i/lB11SvtiXICSCdJtsiZe1K7JDOQcMkloxHMSTzl4hTCIAB+dHnHs/33bb8g1EbQM97
         038A==
X-Forwarded-Encrypted: i=1; AL+hErHMcnpUavS1bJQ7YhDqOou7Rmy2V7MFCHeuIYtIOR2iAydZbfznEFS9MOkOx4/d9mjoN4nk+FaOGHsLqmAhJFFB@vger.kernel.org
X-Gm-Message-State: AB4q+uFfhczZJMsdG9oc6MIjk2KSn3jOYCclBTC8YecwVxHlwIJol2tz
	FNMjT+jwpqKwj3yeAgRHYh0bJ1WMp5CVX23NkkUrkVgGsu+RNWXqaFFQ0vqeLd5X3wSmY2gbZJu
	tdmLoXpHJakilw78KS831wZIfTiaJpPB0cnoUqX5eCw==
X-Gm-Gg: AZFdTZdp+fZ4J3dYLCMrsEIosOxud1V9OO5vpT/vFJQupPWOw3DmO4mnFfKYaz60okm
	nm2IrA0K9c7JZAJeBE9blYX3qm5Gc3+ScZzHYq/MDStaeYK/Of4ybVZ0ZQWby5P4/IwR7+TcIp2
	MVIkb+z3I+SOJVm+f4gjw3pSvECLuHEb2muhTD1pLD/tmiKmBXwhsFsjs9Jkfr8sd8FPawRtOBL
	Vp+ckuzjTYFgofzFT02PzHSrthmiNWakf2PMh+/VJ9lAsvz1MlDeJIbOWHskuCBBdXoZ/ZPbg1f
	S4U8BkdcJ76GD0Tg+upDJ8vkzwOQfhul3oMfQgV2nCMt93eU/koctjk3L028CEpIPf4sCBW2MkW
	nlKK5zuMVe5w1fIMfB5EtuCGAQECFbIpI9E9je9Plmj40zL8rbVTxkkr7EhoPfZPb
X-Received: by 2002:a05:6830:44a7:b0:866:7155:7067 with SMTP id
 46e09a7af769-86684064246mr1073443a34.30.1797935928252; Tue, 22 Dec 2026
 02:38:48 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
In-Reply-To: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Tue, 22 Dec 2026 18:38:35 +0800
X-Gm-Features: Aa3M54qrwTBL_i1e5_E6eoiZBTg859_kGhGwrpUp6MV8tjRZkuEJuZ8O8Iroe2Q
Message-ID: <CAEEQ3wnfO97pc5tTCjrw0H7aWEw9uCgEtvV2WhneHCC0nSE8EQ@mail.gmail.com>
Subject: Re: [External] [PATCH 0/7] drivers/perf: riscv: Fix various issues
 reported by sashiko in counter delegation
To: Atish Patra <atish.patra@linux.dev>
Cc: Anup Patel <anup@brainfault.org>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Charlie Jenkins <thecharlesjenkins@gmail.com>, 
	linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Atish,

On Tue, Dec 22, 2026 at 5:33=E2=80=AFPM Atish Patra <atish.patra@linux.dev>=
 wrote:
>
> Address the issues reported by Sashiko's AI review [2-5] against the v10
> counter delegation series [1] currently in riscv/for-next, as noted in
> [6]. Most of the issues do not affect any regular functionality but are n=
eeded
> for correctness and to avoid unintended side effects of misconfiguration.
>

The seven Fixes tags point to v10 commits in riscv/for-next.
If v10 is reworked, those commit IDs could change. Is the idea
for the maintainer to fold the fixes into the corresponding v10
commits, or to send them upstream as separate commits alongside
v10? My understanding is the former.

Since v10 can still be updated, could you send a v11 directly,
with these seven fixes and the earlier patch
"drivers/perf: riscv: Restore SBI PMU fixes lost in a rebase"
folded into the corresponding v10 patches? That would give the
maintainer a complete series to pick up and let us review and
test the version intended for upstream.

Thanks,
Yunhui

> This series applies on top of riscv/for-next independently of [7].
> Pre-existing SBI PMU bugs (such as the unprivileged exclude_kernel
> bypass via config1) are left out intentionally and will be a part of
> a follow up series.
>
> The patches end up in a bit larger cleanup that I expected so I will
> squash these to v10 and send a v11 in case Paul prefer that approach
> as well.
>
> Tested in QEMU with OpenSBI across SBI and counter delegation modes
> (non-retentive idle, kdump, KVM with/without SBI PMU, and SBI v2.0).
> RV32 changes are compile-tested only.
>
> [1] https://lore.kernel.org/r/20261211-counter_delegation-v10-0-f1cf3eba8=
3ab@meta.com
> [2] https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
> [3] https://lore.kernel.org/r/sashiko-outbox-263247@kernel.org
> [4] https://lore.kernel.org/r/sashiko-outbox-263282@kernel.org
> [5] https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org
> [6] https://lore.kernel.org/r/4ea46c9f-8b54-4d53-925a-ca541548366d@linux.=
dev
> [7] https://lore.kernel.org/r/20261215-riscv-pmu-restore-sbi-fixes-v1-1-c=
4fb790358e7@meta.com
>
> ---
> Atish Patra (7):
>       drivers/perf: riscv: Fix cyclecfg and instretcfg writes for counter=
 delegation
>       drivers/perf: riscv: Fix legacy user access with counter delegation
>       drivers/perf: riscv: Reject raw event codes wider than hpmevent
>       drivers/perf: riscv: Fix counter state inherited across kexec/kdump
>       drivers/perf: riscv: Reprogram delegated counters after suspend
>       drivers/perf: riscv: Handle missing or pre-v3.0 SBI PMU with delega=
tion
>       drivers/perf: riscv: Unify counter mask lookup and fixed-counter se=
lection
>
>  drivers/perf/riscv_pmu_sbi.c | 279 ++++++++++++++++++++++---------------=
------
>  1 file changed, 144 insertions(+), 135 deletions(-)
> ---
> base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
> change-id: 20261216-riscv-pmu-cdeleg-fixes-52a4d8d03a32
>
> Best regards,
> --
> Atish Patra <atishp@meta.com>
>
>
