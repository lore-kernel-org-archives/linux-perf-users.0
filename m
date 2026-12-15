Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797373056;
	b=ev6+HOuTqDe/eKOLwK/7muT8O5VWcdKhcptKGQcedJhPqYzXv62FzBOzllWpD63x22S0
	 Abhel+0qsG7sQ1XxlvXNGb9jL+2H+yF4s1W5p3ukL577tkDRq0Wxne0A7ruH7hiQKp7Os
	 OswKjjYGFubUFtUVn7ptHxQDtJsbuyuJ3gTOvMXUicHE3YFFt69A0wWscmPWCtIOywnOM
	 HufHgNQZXbyvwTjjiuiMBs2NpZef7PZqYGd2sXjzhm8gmFLhhx2DiC+7YSySCwgcpxKRv
	 uZwLnjty/bsBt5h5lsw4aGyvzZ4I4JDl54rddw0f8+fKaRmvUtfnDuc/6WFiNrJAcUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=eqTm4mKAXt2V8trWgqSvpuTyyPMzshNcEbsDsLnO21c=;
	b=qmFAVMRQK/nwJzTCP01Ewrpoe+VevPOu523WEC3caaBhWAPQ7IUwPLIL1GoPVTqkLai7
	 YK+lC2J2Ol19gZ34Hi8JCe6I7BohO8c1FRj/AxWio2RPhgqhbdW/PETrdoUxNG7gOUJ0y
	 k01SH0PhcT3cIx74Ys/1zV9QjXynUOQA3IeUCRmU5Qbe/TI9ciXLJh4AIGTOxbMiwzdFo
	 LKyU2vO/IApgq2k6iQeuKTKHF+0cvB42Dh9KiXAoZhmP1hNsOdn9JGdFDSiP/hgqmx2ll
	 cx+pstJ3Q75nGhdlcMNesbdsOyzMSU90UKw+fNVzDWFTWX6J31kXK+94V8qOSSX5kag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hZvCXU6s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1831B606A322
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 22:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1831B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hZvCXU6s
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1417683c88.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:17:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797373055; cv=none;
        d=google.com; s=arc-20260327;
        b=p3qmW8QI3iNSoPNc8v7OfYd6AGTSUyugl54UglV4oAYPBj2yfP62EdKMh2drDNw2tP
         OEdtE8sk5e7w0Oao1XP6RiQRsRzCIr6FbIVEeu8JvE1nVOIvxSGfLiJEihUoCcnppzQC
         CLszOEit3tofEKBdX89P2Yv/Hc/v0HdYFmMwTWDbJHfccNCtiBCgvbXv7mQUZc1IReX+
         U2HIHf8GaOtQvgfOCEQ6Vi1yX0tp7xaoVtDKwLXo7dR1Vk+/kZfa6b6O2ukToMYt/ifh
         nUyxCg9akze1yPC3SKg5QCJ6vXvocm7Ibwa9hidumPkVSD/Q76EDAyUbs5CpR4y8gdif
         h28A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eqTm4mKAXt2V8trWgqSvpuTyyPMzshNcEbsDsLnO21c=;
        fh=0zVHGC//SC94CWFKHtFt4lnskmkXkJNNy7lE0FDd3Ck=;
        b=AXEpkxA5HyKVfsJ0aW2B2vybWuNTjL6+g27N2OW5b29Wzjm3iVWZx9cfrA0kIlO46t
         z8yt8t/YOhhaEqOBNV6Yo1T1MBySOe7zlGZtsKK1mkrjRYsM85Gljdw0WBDFKSDSWvBt
         d8ymOnwrhXD+ck8SA8qrI1gvkpAFmcdVdEO989xzn98JQy+6X8tUYimxCWUCDGRPMJWD
         RH3ZkpFUBLHNtM/AJTMcpU+HWdz/8uHb7Vvl53ioThxLv6EDDW7fvSr3Y9Q6Y9KNYVYd
         HrF1nuVuylcTJ/ZTnzcudqlOr1RF5c46rB1B5oBXIfzwBCgs5Km+hBs3wSLL+2qS+qCa
         Ee5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797373055; x=1797977855; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eqTm4mKAXt2V8trWgqSvpuTyyPMzshNcEbsDsLnO21c=;
        b=hZvCXU6stOo3A1OJyQvCvR4MbN8/kOUF1cwvcrHXoGN2WKrT/zDcLjDcLE19dabUPA
         R6JfuU/9XnCV4sTQ2oG0a9mD3yZ1wulj8KlmZ6YoXHt2N3d4YDISQml52+JCbjBonfh3
         ZLlHUeV90WTDDhIUqZXeN5UWjf0EnuVm2mYMcSvIKrw5RL3JBU9dslIWuN71rF4JJw/9
         Zf0XTp01f9PRYrRcHw2R7op4ROYG/AF0XGHqVAVhBFcQb8ihHQ3dPP0nvO6OMglgMHQ7
         TGnzIbUV+VFkAoTUibRa7mrewJcCEWKEoEMGe2/UfjKMVk6zR6toN/iNjNXpPltd/xyL
         Cbhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373055; x=1797977855;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eqTm4mKAXt2V8trWgqSvpuTyyPMzshNcEbsDsLnO21c=;
        b=RBNv6PQ85g6TnTylkur0EX5sk5P+p+je0WCYILpvx3PRSIgNu+hbkRh9RFCHtnMZrN
         D/9vHnQcc7OTYOWRrUAs5jFq/mSh6bQPG/VuR0rp5aXOrqwnIWZJWXLDDQYbZvN0AaYJ
         7loGCyimJbNjk1a2VNdDdCw7ZEHXuhavI6S6mFcyM9VYdFbgDk7R56v6o4VCuQRDn5mz
         8E9Ysfg1P+49eRVNuFGEt6XF8svXUm/aRKqRrf1R88ENBQfaBwcl6q793BAduxF8zejr
         mq+4HRFJys5js35icxgfgTi9sJ9P87bxvRWtZ3F47DdqsO8ynzFD4mOpsT8zEhXQvEr/
         +EDQ==
X-Gm-Message-State: AB4q+uEeqzCdE9Q0aBqilUGkkRuZJU3XU7BWyFbzqiVISUP0mwlGgObp
	1Cp4f0MDGzVWlgPIUC1Mnr/vG+tKNpW8fRvo1dPrS4Lt3XW4BZxRPdTBB8rvuPOimWtixSmQe/P
	ODBuFjSErYYXuqyVQAmDENCd3vmtCKNXWJG8ph5otPPHaOHhEEt1mdDoLIZM=
X-Gm-Gg: AZFdTZdqU8Z8sVBA1JqLg2IgcrBjPIvUTZspJX8sLgmE2E36En+G9bDU/rDFiHS1hj0
	E8UbrqEdajefOebaWcnCcJRZVNsUjuCtUAcwri+rvvWa9SbTCoDUscVIkeLSpkRiKGigUY1S17L
	ZWpiMJ4lOiHMHW+FSuwmD23P94qK2cpIaJ8wPI07Z74JbT7iV3KKe4THj09wnO96l34qDS4oEbn
	zg3ngFTVhWnjNgLxEGlBGXGjL0OuIAIBuPRZUfTzQ1s7GpdVb/Wkd8xjH+/10R1d6umpJ9q8TIm
	dupMTEBZ3vQNiw0vP2HICXnCaMYiNpQ5TwhQv/7UtuhFiqXI4dVGVdQB4gOo+uCSZDYdsclGIsC
	dUUvEh/Uf9NWh7RKluTRd8J04q+siWMVKRXf/gqCuiBBK1muO+qqNXp3M
X-Received: by 2002:a05:7022:b142:20b0:151:2e62:fe6d with SMTP id
 a92af1059eb24-1b85a85af47mr845594c88.22.1797373054160; Tue, 15 Dec 2026
 14:17:34 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208003233.2129953-1-ctshao@google.com> <20261214230214.1487114-1-ctshao@google.com>
 <sashiko-outbox-269606@kernel.org>
In-Reply-To: <sashiko-outbox-269606@kernel.org>
From: Chun-Tse Shao <ctshao@google.com>
Date: Tue, 15 Dec 2026 14:16:57 -0800
X-Gm-Features: Aa3M54r_Niitm1J_E6cGiN_dKLfuTTNu9L3lpUwPDykV-F5M9QDdKrEEkPvs_NU
Message-ID: <CAJpZYjVPjT7-wTj8q0t7CbcaT5o0MHi=y1pLCFRzjLHZzwi6EA@mail.gmail.com>
Subject: Re: [PATCH v2] perf vendor events arm64: Add Tegra410 UCF SLC read
 hit/miss metrics
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 3:12=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf vendor events: max() swallows NAN in Tegra410 UCF SLC
>   hit/miss metrics
> --
>
> commit a0070355dd633cb096957583542cd95ee4826c26
> Author: Chun-Tse Shao <ctshao@google.com>
>
> perf vendor events arm64: Add Tegra410 UCF SLC read hit/miss metrics
>
> This commit adds inbound SLC read access rate, hit ratio, and miss ratio
> metrics for NVIDIA Tegra410 to uncore-ucf.json, clamping the hit/miss
> denominator with max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD).
>
> > diff --git a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.js=
on b/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
> > index 9cb964f7c53d6..6e81834c14f79 100644
> > --- a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
> > +++ b/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
> > @@ -760,5 +760,32 @@
>
> [ ... ]
>
> > +    {
> > +        "MetricName": "ucf_slc_rd_hit_ratio",
> > +        "MetricGroup": "UCF_SLC;l3",
> > +        "MetricExpr": "d_ratio(UCF_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, =
UCF_SLC_HIT_RD))",
>
> [ ... ]
>
> > +    {
> > +        "MetricName": "ucf_slc_rd_miss_ratio",
> > +        "MetricGroup": "UCF_SLC;l3",
> > +        "MetricExpr": "d_ratio(max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) =
- UCF_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD))",
>
> [Severity: Low]
> Can max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) silently discard a NaN from
> UCF_SLC_ACCESS_RD?
>
> When UCF_SLC_ACCESS_RD is uncounted (aggr->counts.run =3D=3D 0, e.g. unde=
r
> --metric-no-group or multiplexing), prepare_metric() passes it as NaN.
> In tools/perf/util/expr.y, max() evaluates $3.val > $5.val ? $3.val : $5.=
val
> without checking isnan(), so a NaN first operand returns UCF_SLC_HIT_RD.
>
> Since UCF_SLC_ACCESS_RD only appears as the first argument to max(),
> ucf_slc_rd_hit_ratio then prints 100.0 % and ucf_slc_rd_miss_ratio prints
> 0.0 % instead of nan whenever UCF_SLC_HIT_RD is positive.
>
> Swapping the operands to max(UCF_SLC_HIT_RD, UCF_SLC_ACCESS_RD) prevents
> dropping NaN from UCF_SLC_ACCESS_RD, though propagating NaN in
> tools/perf/util/expr.y would cover both operands.
>

It's very unlikely to happen, since these two events are scheduled in
the same group by default for computing metrics. In this case, if
UCF_SLC_ACCESS_RD is uncounted, UCF_SLC_HIT_RD will be uncounted as
well.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214230214.14=
87114-1-ctshao@google.com?part=3D1
