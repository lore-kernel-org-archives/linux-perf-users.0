Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796960844;
	b=Xun3Q/QY9eK18n1RuODbPlcwQGRqE8AEAW3EYvEG/ZC/HCbDkoZzICciOw/aOx3DB9OY
	 0cvQryBaIrCde6DaizBnFgIwnf2CUffRwMSu5HKKh0QwtuJBC31f9TGlCCdWor/4vC5OB
	 7mIgZoD6nunShngBDkc1ODwLX4oMrlyGuAQ41xgnbihD48SGCKDhTwxhAK0UTlC0sRS1P
	 3b5nAA7ldaX7tbT9fjK5kpIy1BP3HpIRDEvWywXHwfsuKjnASvYu6XUZji4ceY2XpNKDT
	 mIuUui0PouTXi3yyyMxCPADBrlHNJxINBidycKvI08CYmKdUnl+KtJukRwO5bLO5S0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=;
	b=1KSZCFlYYvEOw7jllG1KyMXTm46jApOyxvQoRn+yvwcnmMRTU5tpZLfz1OnpNQzL8MlL
	 YRKIOhBV5Zj8+c7JlxWnXN9MsAlFrOJsccaa5ou/WagUPHPNqN9WkfwtJ4sB7Ohuv23cY
	 oBsp7WU6lwZIvHQWm0FFdojKI2860k2pv97ygZV1th944hnyEvBuwwJOfyOwErE/qHuoB
	 ZI19UvPJE7w/JTBwEC4vc/OfoXs5hAxcP5R8WS9Ev+iRFNtT6b7lzNLxBMhj8e36ycm4Q
	 vSjTSJgD8IwFE0WncwpXzpq5CFCbfJlDgp78w4SLfsn2xaWMw2hoJUNht7hvfnUdj5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dwyJJUhM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A46606A31D
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 03:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dwyJJUhM
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8643d4fae53so264184a34.2
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 19:47:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796960842; cv=none;
        d=google.com; s=arc-20260327;
        b=S30oSjKvXIpoYCYLI99vyjwYlr42f2V8yV3XacFuocTJIw7NzRgalcnUW8cTbNU2OS
         LVv++cVSkyCPscPv3WwuBb8mQeYQjtX04mDffn+wPPOuiyMxYHemXIJ8k0nniI/QiYlY
         7KJQS2fnaIH8GtLkn6uzHboBgkdCxv5e/8oQVxa/mSBRMlbmwNQde2uaJoqauV/X5t3c
         YX6DyZwdvxfgVo7V74FEQ3xyJvxjjyfLgfMfm6lNcHbuJaKoy1Nf2NKyM9fBwwSBJ/E+
         Cy1ltgyRAiYzrr94m0Byd0xJdM6SpiEx29ADOObNJXnagqEvygss+AdulRc16kx/zWkH
         3xeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=;
        fh=AdCtWZuSmyDhngWuBTUAASzvJD4Ypxh8pN7JS31ExLw=;
        b=Nl8ZucCbwNJGAGWd4+Hx617dE7uUB7HXsorANrJWgpzXolIHlsMrk4nSvkqScn1eMM
         EtlGhmo52kEPek+3e/AH8Zb0Z95UXZk3F9QWrnyXyZU4Oo7WDUnL3RB0t0+sOHwzCyUw
         gzafjalQayIRHz2IspCjv0T+6uoT3twI0/tdCYnru+1sAgnZ9hK1hq+92Ia0GJZ71eH3
         YirnIIhR4Za65oJPRgX+DPMvsHEdre3pfQlQ51BYepT77CLJPUKWhMYAI+eNlLq7Mn+n
         yIGdyqBQVGM8NCovQFOmc+HVjAhWkAd6pikHpWy7KuXVeB/6yvHuqpO6olbsL6czFgIJ
         jb/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796960842; x=1797565642; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=;
        b=dwyJJUhM7JDrQ49EJ1z1tYlni+xAQEX9B0Zq0U8SmRqj10ZC+efHoMfVX+LvooT2Jo
         /YQZCXz0U+KvKnf/C3fv5hccXZmdvMoJqTgkEUPTNlkNm9KGKTPGFYxGeLg6+g4GlsFb
         eD2mwCkdFKDgLSaAmKrpgBRvJwSFR35SQXlFp1nm3Tj945APbOYUOYrhWYxavH0Ho1BD
         xFXd5plXac3+fR74GaHIg3MQYhTRM4evnG3cdxbsypcXc/9c+SnIXvWys12gBUHGQtPw
         2BUEv0YWkZLr5iskbnVjjesM8HgkzfhHJMIcX6ZMEKaCqxgcEfva2I1t47dBqdaLHx9X
         XutA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960842; x=1797565642;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=;
        b=a9G3txIaPjSZsTGrPBz0WNhWkENDh7NSFz//Db9SjgOIIyxdpLuo6hiiBoJJ6RnFMU
         WFgGIDzFIbIKgupWqdPauAtGGSr87T127WLnsAgvFtKAipq/O+RsO6xumOlbynrYHmeh
         CFycj6yoOZl96LaX7iPVp4YwYGKLXk+OyObtZLtk7OP1RJbaRPJuaG9BaMeIDMHABrEx
         1G2o408MOJfUQM5tMDHmk9vIBNofq2yHRmlOPz0ef/OLjlUWEzsvhS2LzuEyughYcwi7
         1dYiEKYMODEnqAr3Mt/K0CwFv3RFLeXPxWzaSFpixiIMS+k/jxKWh13I023h0j4q3Mpx
         8qdg==
X-Forwarded-Encrypted: i=1; AL+hErFuCDcLS1aXwE30YO4P2VBAbB8gVTgBe8EV+4DVVRjUuYsEhgye4zOSBi8Eo25tpqY46cLnhYBpkUdfU+TQLc55@vger.kernel.org
X-Gm-Message-State: APuU4Z/hMqbmT3etkNtJJaBVh36lVIPbBantSeT8fH+M8LdivMmxs8po
	yTHZ3m2CwpJYEMfNnQFYQM9aqiv9IhgcNHGSHJAxWjjzZ6fvxGI6b6WFrGXOXfQZ80UlFAtwWWV
	AjmmT2NXMyMAzZkehDR5PVMPSD6fXySMvSy1Eam/Rqg==
X-Gm-Gg: AZFdTZcGRLW3FwQ66NlI/2YebKlXSJd5W7axKQ7VH2klPPdZAjdLikk2q1xKfxjcIry
	ZFMDbHr/FxAfhXY7KKWXibTHd2+rppGrp40BOJFG24z+1Mjjn40DrdHeXRirSgGWoKXdrk0axAi
	i60mgMyAZAtN6vIPheuWDZ759eQIwVELoOq1V/r84olYYFvmykVIXTzJF44YS6m249JmMM6MMbE
	OE6gktXMAt6jF9cuUnQuMKdtK9/u/tyz3S5xNBc8kAjDFts5q0Ok43xju48F5huvQYMX2mJAK2w
	DYSqyGq2cKxkIEnGIgS1E8F29C92DRwHFtRID+WnKdeSFkejUjjIZc4XZMTG3KU4Rm9I53KBNcS
	Fh8VIJxXNB7T4SvfvOpoKgSzNgVv007/J8hp7FfP+
X-Received: by 2002:a05:6830:4494:b0:862:b109:249d with SMTP id
 46e09a7af769-8645bfb6bd7mr1840939a34.31.1796960842500; Thu, 10 Dec 2026
 19:47:22 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210055041.60488-1-cuiyunhui@bytedance.com> <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com>
In-Reply-To: <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Fri, 11 Dec 2026 11:46:54 +0800
X-Gm-Features: Aa3M54oShJK7GkFt3390MS2Er52VUkgPdCWp7mZ9vUMyTiS-asgC-JEMC959QNg
Message-ID: <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] drivers/perf: riscv: Fix crash after PMU
 driver unbind/rebind
To: Yicong Yang <yang.yicong@picoheart.com>
Cc: atish.patra@linux.dev, anup@brainfault.org, will@kernel.org, 
	mark.rutland@arm.com, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, thecharlesjenkins@gmail.com, 
	linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yicong,

On Thu, Dec 10, 2026 at 4:44=E2=80=AFPM Yicong Yang <yang.yicong@picoheart.=
com> wrote:
>
> On 2026/12/10 13:50, Yunhui Cui wrote:
> > After unbinding the riscv-pmu-sbi driver and attempting to bind it agai=
n
> > through sysfs, a subsequent perf_event_open() dereferences NULL in
> > pmu_sbi_ctr_get_width().
> >
> > The built-in driver initializes a single PMU at boot and has no remove
> > callback. Unbinding therefore leaves the original PMU registered.
> > Rebinding fails with -EEXIST, and the probe failure path frees and clea=
rs
> > the global pmu_ctr_list still used by the original PMU.
> >
> > CPU PMU drivers generally do not need manual binding or unbinding. Set
> > suppress_bind_attrs to disable these sysfs interfaces.
> >
> > Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU=
 extension")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> > ---
> >  drivers/perf/riscv_pmu_sbi.c | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > --- a/drivers/perf/riscv_pmu_sbi.c
> > +++ b/drivers/perf/riscv_pmu_sbi.c
> > @@ -1587,6 +1587,7 @@
> >       .probe          =3D pmu_sbi_device_probe,
> >       .driver         =3D {
> >               .name   =3D RISCV_PMU_SBI_PDEV_NAME,
> > +             .suppress_bind_attrs =3D true,
>
> reason for not fixing the legacy driver as well? the
> issue also exists there.

In my opinion, the legacy driver may be cleaned up separately later.

Thanks,
Yunhui

>
> thanks.
