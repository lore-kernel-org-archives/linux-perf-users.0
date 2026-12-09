Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796810068;
	b=IAO9GYy+X1XPZx5Dbwv34WMkd2Yy7Ij12+xzYWiBUBeEQRVGgp0qas3wQ7NtNFRMONSr
	 HMGDrM4gv50YHmI/1TIYccWxGC+sUpPJNh+tUpXYCHmv5CKlVvC0FmfeT310TM3o4I2Yp
	 Kh5ijlteV+Zx1VtcsnXVTE9+4dhxzmSUNrqUVCtnhvvhqhbSos2BspbrTYbD50M6KG0d0
	 j5n7R0q/cm3dOsDSEVGoXjsHpDRAjYNKccZwKmD9MgI4WnGF+WA8uKShhWyN6QtbXEJSS
	 W5tdSvgRlcgyDZ/+9/i4Z8Gia308965A3IqPZgzTpB+8thdpEpWAJfNwj86ouZdzV8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=h106F2ek1VKr0pEOkTFaDe48HyTFKjhfmEJgLjNljgc=;
	b=hQx9b27aScyOiYHQL9nxpigTojhf3t3kOfy7LIxmx1cgc8Q5o8IqyHfULkbxmXLunrFW
	 BV8yQ7s0I6rvdl47I2za41usYnInXnjSQDHDaEve1+psiSxPxVlT/x5ErnXjIb4Ok3eD7
	 aLbJGMRMbxkuHRARWAfbkiYjGYcbEy9Vmh+IaARIvkjKCRLS8T06xpRaUGnkIbDJF2Y5J
	 bf722q7qcqasM91FPaa6PPLd15+/YJKurysZo3edvY3lPBfTpF+u306jXl7gbKQucWX3E
	 bwmthEhH5irDfMfdB9djgwX05Va6yfNFaBRZbiiAgAdbQuEkITIacjvpOYgSxN31NAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2vHTbJk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA212606A32D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 09:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA212606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2vHTbJk
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so2701995e9.1
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 01:54:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796810066; cv=none;
        d=google.com; s=arc-20260327;
        b=FaNboNeeQBcBL1ltiZWIPMvFXBMMH6FuWSgmBJxDC7TzwA1HC2vuGSMKc2VjAiI8JD
         XvFyQk1YS4xHF/ChKHwKWASS2mkI9Ypw6trbKcQMwuAL+GsISsL5aGUZtJr32M4dMrw3
         M5o25outQyBdqpvFOFxKg8xPafuvgzWFYG7w+Vwsp8iAAHeUJ18RmfNYwtisPiYC7ZCi
         nhjhLSLKcWgv9JguQVc9IdA66lOUZbMrDztdR/gyyCOkJi38xmpRLQCJbiJMfhKz+lmF
         XRt9wIPgFEdKgZuNpJJ35o2bifB2pKkhAHYFsDdlC8m5u7SnwBtp46tNS3IGC7jis2OX
         ndIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h106F2ek1VKr0pEOkTFaDe48HyTFKjhfmEJgLjNljgc=;
        fh=BM2dKO0l5ZJ2z/95qR/A0RkUFp1ZQ8mxROZ2aESIlx0=;
        b=YQWLHR94sq9w7jA4hduY0P9Fy5vAfBTR2KpAWG3luOMfANeEEqHiDn+wO7u4unrogA
         v3Zq6pWzBjBq/2FOoAyXk2OLEr0Z9P145stR7IACp9qU0wVEIKmFni1tA47yg/VA4rf0
         9PW2JB0OTNepTIHpLTyHL70fmH8s8tGQB+hYJxA6qFSHTe1NgvcrBc+svciM4k/xMCVP
         bkksyXHA56FI+EF4uC6zJTXCwunU/tKZDwsKraYS0ahn7TC+n8DuN6ZV0r0NzsVF4xEi
         eBuADNDkl1/wKStCEYx3ErrWbO7aBC6YIzANmUJEOxKzJMWGy9bbGF7wHqZfxBOiLTh+
         7xNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810066; x=1797414866; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h106F2ek1VKr0pEOkTFaDe48HyTFKjhfmEJgLjNljgc=;
        b=V2vHTbJkSYumQFTufHRUwriadwIyx5zVkuI+TBdQV4UfZNHgsIW0udGanYP18JJGaR
         mmp1BO5YBcfGUXzIs7v/eneXCehn1phoUzlToPv2H8p8vQvmqqGVcaaj9OtAYQvCqfes
         /G71G2BC9D/FoH0RWdlpaUeAWJSfmXec+UXUjRfw4IKSWS4r/G1POygvNZkXqxR2KBSw
         16lF1HPU7k6SFEzd3DcE/Xv6BtXpz3wT4WTSdWNXMAQ/OMB0fB5jTKuoOVazseIo/ns4
         in9CSUHf7depTZ6EDrE8Yj+CuwynAp+ZqItgRK+TOClfWNUVw1bBBsQfaBfX5azmDNTs
         46kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810066; x=1797414866;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h106F2ek1VKr0pEOkTFaDe48HyTFKjhfmEJgLjNljgc=;
        b=UMWYDD8t6Y8B1wLol38BJl67+3e6z1C5XJzSj4mjhyxVVEwHdU8EkRcU0o6/kCYb5R
         OTkTsYZwFJoSmpRIvabuVD5U/Be4Vf6cOB4B3TkDqhGPMc9fLKB2y6P0pMei9MmFYWVs
         UL6pz8jBKS/Oy1x51QbEwnfNLO6/DuHmqhyBGxYJ6iHMYDkuR/4r7eSVXJM0lFv0Q7db
         yywyXmhUfoY4tehk11EBbH3rt/0OUMpnZ+sxnuQE8Wrmf/hC2T7lfnwNu3DqtM/y6+nE
         gks0va1BMPbYa4Su/AKqqPac5k65Js3wdclCWr2L4crRkfB5UXEdLbrTPcvKUkzU5j3j
         2rEQ==
X-Forwarded-Encrypted: i=1; AL+hErE1LMaTJVd5gRnIMtPIR1pZoTGHj6xPOKg1wZ4/AN0ma+L+gheF8RtcC5aD4heiV6BHLnNGXdC/KwcXfoOoE8ZK@vger.kernel.org
X-Gm-Message-State: APuU4Z8kaJRb3e1Z8ADlbZkA5Hzbz325prkO2/I+faPtVrlHjs6AKrwr
	F4LjcZvrlBPq3dGgEIhbPCKJgqbJKs9Exw3l5a5BdFWqLkyuBgmsPw3baargttMqm5hVDm8ehli
	M2CYatbo9+GiWNPo+6HSNpzy3Rain+Q4=
X-Gm-Gg: AZFdTZcZFAzNSl3NAzAHUD+DKDIOZqjwwAXVO9mWKMJbmSMprZs37whDDq9J7UZhMOu
	1eS1MjrzkXNzlzGODPsTJt8GUJ372kfFtsI6J2ovfZi3bgRUt6p+RNo9GXA/uZJmAKDSGDeCNot
	uqOOxrd3bVlNSBRvO1dWiNQ3XvYeFAKwpZ1Zef39ZHnR4WbRd78gmLRfLI97M7kSb1eQT8Fe8OP
	Ng8ymG6Rq1Y1tkAvSRBVQzzaiAxDUkg4PIi0Kk1v5uw6o3ExZkbqpCQ6fKOunmmLwAMv5XXUlf7
	T9lwdXWGnJEOPwwrYQqx9aczd5WiPvZgbsribBQJ8pV703DjLU/I+wldNIssfEY/qHrMQwYzksx
	3Shs5FLmCCUua82jehXRehRpGQjHFycjdvrH90nGvwqFXO5/IppwCGjHmFXdkz/AMECd66BY4Ku
	nfmVOLLVnMuiWEEI48yrMzg4oCXO7G8k8c77v1K9OXBtyA+Ue0CeDF6GgnnP/PEsbPbgRenFH+l
	WQ=
X-Received: by 2002:a05:600c:4f84:b0:4bb:e287:f4ca with SMTP id
 5b1f17b1804b1-4bc0ed28f5dmr40162625e9.19.1796810064949; Wed, 09 Dec 2026
 01:54:24 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209054944.88433-1-ravis.opensrc@gmail.com> <20261209062805.92250-1-sj@kernel.org>
In-Reply-To: <20261209062805.92250-1-sj@kernel.org>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Wed, 9 Dec 2026 17:54:13 +0800
X-Gm-Features: Aa3M54qO1tKO1WJzFHv7by6ePqUpZ5NebZ5VdDwPv2Eq-i5FXFt6OXbBAsJo6eU
Message-ID: <CAN_Opa9EU4tOSqZQU-d5RmCfgb1TgytvEXoVMNu9v2GHpW40tg@mail.gmail.com>
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>, David Rientjes <rientjes@google.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>, Fan Ni <nifan.cxl@gmail.com>, 
	Frank van der Linden <fvdl@google.com>, Gregory Price <gourry@gourry.net>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Raghavendra K T <rkodsara@amd.com>, 
	Bharata B Rao <bharata@amd.com>, Wei Xu <weixugc@google.com>, 
	Xuezheng Chu <xuezhengchu@huawei.com>, Yiannis Nikolakopoulos <yiannis@zptcorp.com>, Zi Yan <ziy@nvidia.com>, 
	Lian Wang <lianux.mm@gmail.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, damon@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:28=E2=80=AFPM SJ Park <sj@kernel.org> wrote:
>
> Hi Ravi,
>
> On Tue,  8 Dec 2026 21:49:44 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail=
.com> wrote:
>
> [...]
> > - SJ: your plan leaves AMD IBS, Intel PEBS and ARM SPE to milestone
> >   3 [5]. The user-report series [7] has now landed in mm-unstable.
> >   Your guidance would help us plan: should the hardware sampler
> >   work (CHMU, IBS, PEBS and SPE) wait for milestone 1 to land, or
> >   continue in parallel?
>
> Thank you for giving me a chance to clarify this, Ravi.
>
> For people who might not familiar with the ongoing roadmap, let me briefl=
y
> summarize the roadmap plan and the status first.  We plan to extend DAMON=
 for
> primitives other than page table Accessed-bits, such as AMD IBS, with thr=
ee
> milestones.
>
> The first two milestones are for developing an infrastructure that we can
> commonly use for non Accessed-bit features based extension.  In addition =
to the
> infrastructure, it will also provide an example of non-accessed bit based
> extension.  I'm working on the implementation of the first two milestones=
.  The
> community is providing feedback and reviews of the patches.
>
> We already completed the milestone 1, and I'm currently working on the
> milestone 2 implementation.  User-report series that Ravi has mentioned a=
bove
> is a part of milestone 2.  I'd call it milestone 1.5.  As also Ravi menti=
oned,
> it is already in mm.git, so I consider milestone 1.5 is nearly done.  I'm
> doing the remaining milestone 2 implementation.  Once it is done (ETA:
> LSFMMBPF'27), we can start milestone 3.
>
> Milestone 3 is for continued and parallel work for the extensions.  We pu=
t it
> after the milestone 2 because we believe the milestone 2 will deliver a c=
ommon
> infrastructure for the extensions, with an example of its usage.
>
> So I'd suggest you to continue prototyping and RFC implementations of the
> extensions for you, without waiting for milestone 2, as needed.  Nonethel=
ess
> I'd suggest to develope non-RFC versions after milestone 2, on top of the
> infrastructure that will be delivered by the milestone 2.
>
> Of course plans and schedules can always be adapted as needed.
>
> Please feel free to ask questions and add comments.
>

Thanks, Ravi, SJ, and everyone working on this.

Lian and I are moving the perf AUX kernel-consumer API forward.
I'm reworking the buffer ownership design based on the review
feedback and preparing the next version.
The DAMON ARM SPE backend is one consumer of that API.

Thanks,
Kunwu

> >
> > Thanks,
> > Ravi
> >
> > [1] https://lore.kernel.org/linux-cxl/20241121101845.1815660-1-Jonathan=
.Cameron@huawei.com/
> > [2] https://lore.kernel.org/20261005-damon-perf-rfc-v3-send-2026-10-03-=
v4-0-b03452e137f3@gmail.com/
> > [3] https://lore.kernel.org/linux-perf-users/20261009160010.1829642-1-k=
unwu.chan@gmail.com/
> > [4] https://github.com/ravis-opensrc/CXL-CHMU
> > [5] https://lore.kernel.org/20261115205305.99823-1-sj@kernel.org/
> > [6] https://lore.kernel.org/damon/20260816142222.689624-1-kunwu.chan@li=
nux.dev/
> > [7] https://lore.kernel.org/20261124153636.91854-1-sj@kernel.org/
>
>
> Thanks,
> SJ
