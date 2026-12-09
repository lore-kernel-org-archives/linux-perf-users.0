Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817441;
	b=HqAJgqqOvAwXEBND8vH+IbgROTQcAxdyoHLU+QGd6JZjlmlCiVUtH/uQ3VKzFnYZv4QT
	 v+sfrl884gt1fMWXLLDe+nh/Z7YINybk+WxmAZJbbd5Yhxl5bLa4BPOYrrE9Qbn9iePj+
	 Z1lFJZAWTKeSLltHAd7Jm/5tj4zBw/n6gIXZ5tVF/XjB0tdrgb3095ozlkCGIfF/YOJF4
	 rBgmyzcOVmU5jFcjkLTMqtK3Doye6et9VnMjo7wUnfd083QRGvUexqdsXUHoYMWdjKIj0
	 FJDoYtly94fCbLwanVHF1TP3YfOfdqVVg/9YPxo0V4HyZzk+uGuc5apMuQxXvJpZNmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=;
	b=4PXQeCrqg01Jy0EWX2kN4B7MHM2mnmWU1HW40ae9I5KpfQU48BRo3MGsI7We/jlMWF11
	 GjAw6n45yLDYwbojIbnnHjQ5S/FHNC9KUXFsahUAqRR94U1uYbkbVQGsh8kXXh92EfdW5
	 iRPCAq9Q1kMyGg9sVbn8BoHW8vPptjHUcI4HjeqT+E/ihImRcYjTL1A/qxPXwBMXFxkAt
	 sTMt9IXnQwtq43C5L+KS6W/2vxoibCdJ40PCqxdoYhcIMXh/zOm35CxUzYokGqKcjlMaT
	 fBbDgcoHUdWE/uN68JUC5ksvX+Tb7LIjPInWq1wAwoKp7Ao3MTbdyefg0bN1cDNSwxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=H3aEZwaW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E983606A32F
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 11:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E983606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=H3aEZwaW
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-6ddef424972so690351eaf.3
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 03:57:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817439; cv=none;
        d=google.com; s=arc-20260327;
        b=XZBAWWPqptcKTgAl219YiAGnSpQmiZKH47rAVH1hzIjiAGkyKJtOwQ/ZYZ65yegQPJ
         /R+MrnV0pDKk702mVSMjO8zMHiCZGUcY3bOaMoamIIF6qruqBq4KqZk6ETRpzzmvCtl4
         biGHUNBRr2DWKal6UvYv+EJqZiEzWkJIraMqRGaLk2Pn1yRTqrovQc4fEZiRb4lkaqcZ
         QJm2foTSS/JSCqX3MxOX1B6e+/j2/x8CsZ5FmpuYYkLat6ZZ4WNpYhMSp3oTAXsPgBqv
         +rCPiMcb9M8lSzpcVa4YS8OUFvVl6C159iEz5ZK9Hv7KSqDxS44zkOkDboqwLENLGnfE
         5TXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=;
        fh=VRMJb8LSUOLmSK4+7SohZ8kuyGWwTZVwzuwitmWRfPY=;
        b=dh0etwSiqjfm5L2ew/zcdzHBm/udSMnX+AnqqMUHcI8xKLH7Qn7VOsdSeyLyyA9rho
         ZG1SH3ipqy26xZSn4ixMExtMlEVb0rlVtO2YYLuSOI1rwapnzZ4Igut+DZ+7qyW3dpQl
         ZseZoCZUtosl+0SgNZlO+txgdS8uGBNZfgEO3T7sZn2RIyYyfL8sfrPjTGdp7jEhWZ3V
         28yIo+h/zROwIG+J3XpOW/f51EbZNdk/jrCdW224x8Bq6kjSVkfL0cUXaX5Xk9oC8i0s
         BGY7ug2UUzMbyVRlBEppot8svIM+G8441zoX0ZosZdNE94Yg6OC05luP6wSbYocXNYH7
         Lphw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796817439; x=1797422239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=;
        b=H3aEZwaWUKbJa7yJmqGCYG/4oZFyJWnTjzZG7lHZkMd+esAA5g8LmsohBshOpgzkZE
         M/I8Pl7WP3OoBZ+z5+9pdOlP3gvoikTe7YpWBE+c+rM0fh6OgqRAYvCDgvJkNviIxDj2
         uWTrHAODAhCpHj08zsDrc7JTrfdXeoBDvgn6NKViVEww1AoSWaJDKD3ypWwRuABV0/gD
         x6bGhuLHNMnW/Pi4MOf8fn8LgJMpR85R4iWCsJWSYeHIYJsamH/LhZqAh/+EGHAd5d14
         BiB2PYG3EmeVwMrbUkF3i2aryp5p6tFlsT+v3buRWDIQRkcF8sfdyrqaAyY6n4Td+qpQ
         b8nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817439; x=1797422239;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=;
        b=Dv0Cgja08D/E7KXITwwq+1/ztlaErdYfxxkr1Uz72iQ923znIa+WYNxgpofeV6XTOR
         Sa5JYFsQNnY9a+4mp9avJIIOx3tRO5ebS49M38yspYj1Iu/94qsRAnMUy2S8K6m8uX2V
         kU0jEPKmng5f1/JHwPa9rYMOVM/Tze0KK8BX1D428kfM5uIDbWvj+4qvHxmspoao1X43
         Cq6QZc+wTcVpFRRYz2jgOp54WNWlHYuOdDGUHPSdk1N/ysbRDeeU9cYTBqAHvV/punnr
         ElECBT/w+OHhF7FrtebvfG8dkV9GVWPRpqQzXFWYr3pF1YNuNYj2/uReL39jLbOxV9Lb
         QBQA==
X-Forwarded-Encrypted: i=1; AL+hErFYz/ev+YaytkkY6BVEEIPH0DVWDtdyrDrjtEj0ryNvswJxBaJb8RSnTvRg0Y3A7Kj2jXbbWi1TUFcF3ntmWrP+@vger.kernel.org
X-Gm-Message-State: APuU4Z/0x7mG5lCzSC2Tf8UUSswkMBkWChGc6EsZ/9JFrBf9Cl0f1HCL
	4F3uy9ANu2y3RxybXIDC00PbEv2cWUsd/k3uGIHANU4uS1d2Z9yEutcwJ6fCBh++Vf/CMCCFGom
	XpaahX1XyxieT6JlyUTp7GR0swOvElpjsck24kQGf/w==
X-Gm-Gg: AZFdTZehbPEomOJofKcPCvnz52Hi+nfZ9WklMYk/r5zEAnHBEqoMRgx4+UGMfMBeI3o
	41Orfzmwwo+0lCDlq+eX+/rhb4n0h6zNrG+1tcj4odmZJLm5MkkKhlrGRsygLApf6zBoBrG0jHr
	479YdyINl86I6Ui5z6Cg2bg4EWNoVDQp6IZqVj/KGUGFQODuZutMGLMl50elP7JYlZvxIBy2hMu
	KTbRt4bS5JckrbJ78/NCJMUNsb2ebr8wn3aHm+CFa1plIYnHNP9qCWTzkI9hzMVVMjZVE2Foce/
	mmH7B7jaRoyiXg0YtRCSVc7M8OPTVvXa1HbP0994OgliTEqrXrsC3fGoAV+v3S8HoXeoKxyf/5X
	NZyEUOFXs9AnUuyH+CR2d0P5pRVC8EzwA8fo9VLk78q4o45vok9ZJoJqWQBaC
X-Received: by 2002:a05:6820:61e:b0:71a:f900:5348 with SMTP id
 006d021491bc7-71c299e08c8mr1724891eaf.32.1796817439250; Wed, 09 Dec 2026
 03:57:19 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <20260807-counter_delegation-v9-14-58658104e487@meta.com> <af832d45-c73f-8ccc-45a5-d9e2633ef7da@kernel.org>
In-Reply-To: <af832d45-c73f-8ccc-45a5-d9e2633ef7da@kernel.org>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 9 Dec 2026 19:57:07 +0800
X-Gm-Features: Aa3M54ql2QF5YK8pEuQSQgGpE-MHkRCmDJbsMaX-RCltfi2gVtSn3wbr5PFkGMs
Message-ID: <CAEEQ3wm7LxfJMXkeGfuLc5u1Ni5a__2wOUV4kJZxCAJ2JGCxHA@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v9 14/20] RISC-V: perf: Implement
 supervisor counter delegation support
To: Paul Walmsley <pjw@kernel.org>
Cc: Atish Patra <atish.patra@linux.dev>, Will Deacon <will@kernel.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Anup Patel <anup@brainfault.org>, Ian Rogers <irogers@google.com>, 
	Rob Herring <robh@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, James Clark <james.clark@linaro.org>, 
	Namhyung Kim <namhyung@kernel.org>, linux-riscv@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, Conor Dooley <conor@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paul,

On Wed, Dec 9, 2026 at 4:19=E2=80=AFPM Paul Walmsley <pjw@kernel.org> wrote=
:
>
> On Fri, 7 Aug 2026, Atish Patra wrote:
>
> > From: Atish Patra <atishp@rivosinc.com>
> >
> > There are few new RISC-V ISA exensions (ssccfg, sscsrind, smcntrpmf) wh=
ich
> > allows the hpmcounter/hpmevents to be programmed directly from S-mode. =
The
> > implementation detects the ISA extension at runtime and uses them if
> > available instead of SBI PMU extension. SBI PMU extension will still be
> > used for firmware counters if the user requests it.
> >
> > The current linux driver relies on event encoding defined by SBI PMU
> > specification for standard perf events. However, there are no standard
> > event encoding available in the ISA. In the future, we may want to
> > decouple the counter delegation and SBI PMU completely. In that case,
> > counter delegation supported platforms must rely on the event encoding
> > defined in the perf json file or in the pmu driver.
> >
> > For firmware events, it will continue to use the SBI PMU encoding as
> > one can not support firmware event without SBI PMU.
> >
> > Signed-off-by: Atish Patra <atishp@rivosinc.com>
> > Reviewed-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
> > Tested-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
>
> Thanks, queued for v7.5.  As with some of the previous patches, I had to
> make some changes in order to apply it, so I'd appreciate it if you could
> take a look at what was applied.

In the applied d03059d268, cinfo is a local union that is never
initialized, yet cinfo.type is read directly:

union sbi_pmu_ctr_info cinfo;
...
if (ret.error)
        continue;

if (cinfo.type =3D=3D SBI_PMU_CTR_TYPE_FW) {

The v9 patch had "cinfo.value =3D ret.value;" before the type check; it
was dropped when the masks were switched to DECLARE_BITMAP. The
surrounding code still reads cinfo, so the applied version uses an
uninitialized local.

Thanks,
Yunhui

>
>
> - Paul
>
