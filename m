Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797854538;
	b=jNWWT7IbPsJGOqlBFqI5aTAsSTwQXfr2ewxLyiUY3iR2IvmtOV4w2qCBFC42/vy0v0W6
	 7QymjRl0qvhm06YwBXtsAd8n3NPBHFhXDbGlA+YQwMz2jS2VBkm5BPUFEGE6sFXaJCYkT
	 1Zt3nVj0jw1lObFq0dYEn4MueSg+iT1o1Vf/Gd9M46d0mXqYFRgumAZceNnJsb2MYyqB5
	 L0lCdaA/0CCtB84IrbtnUnWtwQ60X7dkwh66aT7sNxnIyYFNEdlNRfA3cmxXqVGK6iv/o
	 pFn2gPnv6BLCNKhnpA01j217Zouh89zBl39iyxoE0ydKeYUcRR5rrpwRmIMPDiasJ1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=U8dYOvmvEHBjQcZTKUWeRNuSYwkFUcbjwKoib+qiDTs=;
	b=bETc//IUtiZUv0RZOWvmQCL+VlCykzOLxn7R/7JxJXd4BmvCNDTn26Jp3GaOx6F2teVd
	 pQAH5XzZ4+BcGdaKPqUGEvXT+VNd96A4BPtll0UDPFG167pjuXDsy6ppYhfxPgInB3TlQ
	 Vj7Gso+9jUInrHtm39+rXprAxBBQFdMv3Tl3ZU5I8l1cfSmUqbg2AC7gTJVcTdP+/4Q3/
	 CRZ9hGrHGcuwMW8MnE7XTn21dELi4I6EKIhwOP3smmV0VsntcIuAPxyynFSsfUlbe3R8b
	 i83uYcaCAT/MKusrHXXNZvzjcz6XZwCzOhwGUlSu3bYIFgUV6xd2Jjrw0IYFAv2sU3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtsDBIZf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC09606A332
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 12:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAC09606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtsDBIZf
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55ca0025c1so716760766b.0
        for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 04:02:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797854536; cv=none;
        d=google.com; s=arc-20260327;
        b=GsXX7pu2g0Lo6LnSjGRyE51VdCVGs91k9Kz2SQBt6UiUUvx66NDZk8k7uEhgAN6i2j
         QsPXE2vs+VOKQUsVG/ibKb2NVMVlW6Elh67C7Tg8S2dCKahMtGjhIVHRTbiAbBIAi+3w
         fRenDaB8cUXI9jsfItLAGyEYqrJkuhtoNhUPmadhKOKjshhjxKNVw6F4eiwXpzHLAYqB
         OKGEE7MKPvq/mRCCzgyzuyi1LJrRvXIlVuTiOUfa656UY46VspVJ7Nj8RXRTF5JFuqYl
         x9KA6ukwCKSEokDqhWC6wQk69hH9cDVBVkB1wOJJDhZtf75qfHy+WPRCuCkhb5Si+QBr
         5YlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=U8dYOvmvEHBjQcZTKUWeRNuSYwkFUcbjwKoib+qiDTs=;
        fh=w4Nv68MKA4l+xju+vBeXPoTrjQOk5Pcyz4E+7SlGIaE=;
        b=gdgas/auO+C8RbON7tCZhgOU7l0JpQkbeK6llSk4N24G3eOgknWzCY/Ff2sxyOvErN
         qGUCg48werHd/fwrRA0JOxZDp6cyxJmds2Xy8CvVWDjTnH+V9lyhJT/lhKeQmUT935AP
         YuLQ0eaEg+/gDiujtATBfcyJ4LjU0cHX6wdUfXpoTMrVfcInCksMUmFrdCJpAgEHp7Fj
         R3eiedTjTBJRCdbDdu+nAOmCDdgQCaKtQ7Mroo4WjFWEPkSx6mnwEjFGoltjqFK5fEpn
         87/xxIT8v8v5xuzOIM50h8ekWQ1q9SBxRbQ9koDiIY5uDYZpGjNVwy0UPjevu0Ab+cN6
         w+YQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854536; x=1798459336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U8dYOvmvEHBjQcZTKUWeRNuSYwkFUcbjwKoib+qiDTs=;
        b=QtsDBIZfJk5aJ82DVHB70xdctKKxipQnNysxKaixbYq1aeViXPFhVzYeBIaULVOk2R
         IgGybOEu55SPtLbbHqehar3myzlyu99UnLZqW53kwxqOBH8mzPfwMb3RcuT22mVD+U7F
         0eimRyoe73bgrj3zkJeYoCNmjinjHm7Svu0tHapydEsjVeSaJ0FQwBitLCxuiRPGbYI/
         q1JSYcvyrRd7fzj0lxwdTSmz1xyZoa8SQE2YO6H3OjjM7dfs2sKsMZl9pZUiWIwWod5F
         tScIXJ3G9avVaDLv+vMdpk0GeqAdYl1mQiEfmtf0AFfnSEqrlGMPsNmTxXsN6dwYAqOv
         WhYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854536; x=1798459336;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U8dYOvmvEHBjQcZTKUWeRNuSYwkFUcbjwKoib+qiDTs=;
        b=Oc0Nq86ZIs7E68mwFGK3UlBaZ9vgK1js2UBv0F8+4udUfEOsX06T/s2vMMuukQBrQt
         3Q/4XHbSXnww0ApCWpCfPcVFKxHEnvGaRYINxuA67IRfzFmRPMdDBCpH1/ap1cOW3Q8x
         Bmpdy4L4yZZm156GVSdW6Hlo3KZrN1ccQUjcgAvdmw+g6t/ucNwQPGakEkrnzyGdDmmO
         UDWmY6W+FWCgj3HHAaY8YIeMGYygOSLlZVSiIuddkd8lVoUgLBU9OBVt/7ICp7AmkkqU
         9EK7CQLs/TVub7khqVczxG432ap9iUe3JbvxTlpaUYxR2aSouFrhUqP0yynXMqZojCjQ
         0CEw==
X-Forwarded-Encrypted: i=1; AL+hErHaUDo5eYrL9b/r8JcnPhYmLiwZTMkBjYZRdUpqvv0U00eSUI59vsZXWMwsy4DfUOrObKn9EGJN+zcvA3cGAdaG@vger.kernel.org
X-Gm-Message-State: AB4q+uFlauqqnkEUIb2tzGCqJvX+J02YlY1L4Cf1m9zzlYUxZ+itbK75
	waaP+n8mFGz5pTn7sKmrraQz0FB8vVfJPhJjbq8L0F2SSss12/ibLVl564lXr1yBkUrg42CPsgD
	thypXSPXa1lUOOGPY9t8B6ylUg4dSVCI=
X-Gm-Gg: AZFdTZeodHQJGvlKIg04MTIXtgX6PXnegjXNFE7OuOnwoqgS7PM4kDM3UjCaBN1SL2v
	qMllPIm0+qb9KPDpjTeSjRCt5252ZzU6loabwbYWtVtkVRD5Hm/ZD9eTnWfEuDvzmRW8ZX/R926
	NrTw+DG3D9g8rHqPQzwvB/+iiKrPE59mDbYuH0gWAK0DLqxBResy0Lt4WW5g+3yxhsn5UY1DEkQ
	lP6CPs0s6wK7yEZaI1bnlZ87rnaKsfQw+3gbZPTakb8LCU+9ER9MHs4AACaKPkKb4r9UtpwDeLr
	ANH82EtC7C4/ljPTZF+uiLKipWtg0NASlupZhjSAuTst15HXIzoDhAbOxRvu/6xtHjV3tpJy9xH
	dxdJzL0BLAIw+XB3iQY+o5M1e2FkjA9AHpZNysRb31fr0E9i+yW1Vu68KQy8Gg2IADj41L7Sqo9
	RJHDt6Iqedhv2iBSxsGug=
X-Received: by 2002:a17:907:d405:b0:c50:f0fe:438a with SMTP id
 a640c23a62f3a-c599c55b413mr437573366b.8.1797854535430; Mon, 21 Dec 2026
 04:02:15 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214143216.238361-1-puranjay@kernel.org> <20261215160228.GI7232@e132581.arm.com>
 <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org> <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
 <20261215184917.GJ7232@e132581.arm.com> <22c51e28-9ed4-4465-9afb-09f1918148e7@linaro.org>
 <20261218104648.GM7232@e132581.arm.com> <0d194756-8d9c-4e1c-9f3c-34c505431ec5@linaro.org>
In-Reply-To: <0d194756-8d9c-4e1c-9f3c-34c505431ec5@linaro.org>
From: Puranjay Mohan <puranjay12@gmail.com>
Date: Mon, 21 Dec 2026 12:02:03 +0000
X-Gm-Features: Aa3M54osWahDokCHW9D4pO89l6MiMLUWoFRJT5hqivW2xIipV2k7-c6-Rhrx0OI
Message-ID: <CANk7y0gLKvQRy4BXiYSG-SsVk1JBbecmesXHYC4VqO+Qn39+yw@mail.gmail.com>
Subject: Re: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel
 branches are recorded
To: James Clark <james.clark@linaro.org>
Cc: Leo Yan <leo.yan@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Rob Herring <robh@kernel.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Kunal Pathak <kupathak@meta.com>, 
	Andrii Nakryiko <andrii@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 1:53=E2=80=AFPM James Clark <james.clark@linaro.org=
> wrote:
>
>
>
> On 18/12/2026 10:46, Leo Yan wrote:
> > On Wed, Dec 16, 2026 at 10:26:38AM +0000, James Clark wrote:
> >
> > [...]
> >
> >>>> For v2 I can add an opt-in format bit that leaves FZP clear. Asking =
for
> >>>> it together with kernel branches would fail at event init, since the
> >>>> handler's own branches would then be recorded. An event with the bit
> >>>> would not be scheduled together with branch events without it, the s=
ame
> >>>> way as differing LBR filters on Intel, and a group mixing the two
> >>>> would be rejected at open. Without the bit nothing changes. Does tha=
t
> >>>> sound right?
> >>>
> >>> My take is this patch effectively reduces the rejected samples for us=
er
> >>
> >> Only for this specific use case though.
> >>
> >>> only recording. When both user and kernel branches are recorded on th=
e
> >>> same CPU, this patch keeps FZP set as it is today. Would it be a
> >>> reasonable trade-off to avoid adding a new ABI?
> >>>
> >>> Another reason is that CPUs with FEAT_EBEP could mitigate skid on CPU=
s
> >>> that support it, potentially reducing the mismatch cases.
> >>>
> >>
> >> It's hard to tell. I'm 50/50 whether it makes sense to make this chang=
e or
> >> add a new flag.
> >
> > The PMU driver leaves PMCR_EL0.FZO clear, so counting can continue
>
> Yep clearing FZP makes BRBE consistent with the PMU counters, so I'm
> also leaning towards V1 of the patch now.
>
> > after overflow. When BRBE records only userspace branches on a CPU,
> > the kernel is a prohibited region for BRBE. With both FZO and FZP
> > clear, user-only counting and branch recording can continue up to
> > IRQ entry from EL0, consistent with the sampled IP and FP callchain.
> >
> > I'd also consider whether llvm-profgen could safely recover rejected
> > samples by checking callers. We'd need similar support for kernel
> > profiling anyway, and it might help us avoid adding a new ABI.
> >
> > I lean to this patch, but I'll leave the call to the maintainers.

Thanks James, Leo. I'll keep the v1 approach then, and send a v2 with
the expanded comment and the Fixes tag.

Thanks,
Puranjay
