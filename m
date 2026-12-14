Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275037;
	b=PMk0XHzboI5EPvWMfIt4KWTEtqlNF/7djCUtu/bZpRvQUCVdBFwMpR77wYjfjgbWx2fO
	 1yedOLOwpAXw1S3P9i8Oq0S3oKpUQA6eqGPer2YWS5c9EqLckFogdKe3rFZsNne7Lld2I
	 FcH4riedPSQA86UarjUpMHw6Wun5MS7DzxVETVHrlPtt7ZoTRyg9Vj1E87ZUqP3LYVVM4
	 dkO4ICAvFBLvXOQ4MGmm6wdRNNzIbGfuqUmzNWEbd5V6bRa1nI1d3YZEwK/Qwz5UoKxVK
	 SH4JcP1j9kIiPF2jpdMF0D90Unz+GnPqdHHBT/vNuYIDLeRZ6d+3fR62gYRoVwiQNhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QPA7TXRTUkYEWjYueKw9C6gBgQ0/lvaye9ikcll5wgk=;
	b=wp0lYWag764g5oXA87Gb0tg5O6dTyFSan+uwWcXXvXocyOrHCp0ubNBwNiAVUZ2xqnIT
	 fpI6PwcwO+doqcpPqJSIj2hffYFDQjGtnATLe60AWKu7vLSAQSxQV4cRE/QWEpd0WTq0u
	 +Wd9MjqaKZeDnDCfc+Y1X034umps7HfDfAwXjENdYVMDFmtoYd9YG3oQAaA7pr4sSXYSs
	 e7UYF4v+R7ndnxpYawSQUrN6NJiTrhzj1rPsEWg5hUF2Tj6Ng/bEkdd93WEOdkAehDGKG
	 dGZ7FVI+AkvnbQ2ptlGHN6VpYgR2WcTfdvJaUHqiJqjZIiIY1UwhphV/V+fYj6oGshw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HpMRegsA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E22606A322
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 19:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E22606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HpMRegsA
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55c7445cf85so31431cf.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 11:03:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275036; cv=none;
        d=google.com; s=arc-20260327;
        b=AirGpfvgnKeHg9GNJiu7NvKPFhaAh+VhoeTvOp40j2O8dB6PqKVcsM6VVX3gHht9+n
         4Bespj/MSEH/A4p4I05Rp6kcLZmGtT9KkOgRVTAFj+oSow+OwGyXGDlSopXb0DeyYwJD
         UEBwwEsdgYOS/ltqXc+jIHq16ot6tqXBVBcoP2EzS9tbzHao165fr6E4X8Q7vufst1HH
         dzwFvFKomDRXBqXV4ActYhcj0NS4zazN/Ufqp+PjwAwpolCJJIi+jrp+5xoudMlxt06G
         n0B9yy/z1dpKZJg1p3jRpVVV2k9DeaNQckZqevH2G0seXFzwkA6B+1ZDaVGH17F4tRxB
         JsVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QPA7TXRTUkYEWjYueKw9C6gBgQ0/lvaye9ikcll5wgk=;
        fh=Uy9lDehCtlmDO6lZLLWxkgMzItBPekkO3SnW/QiujjY=;
        b=S5n6rH5A8dbaa5TcH5smrKQhcfrEBOiAhPvG9qMmzbReZPxYujp+V9aW4EbalcoIoz
         jleAEqiICvJOnfgUQdMyuCMaEjfcZK5fFHFJfkFL1cI3QfmE2q37k6O3h9iRgXwbtcHp
         LYg7mFvJP0PpFwTBORz1pMNpNcBc6lmZbU67OkC6qrl3qSTezJJzKikCp5OZW6+bcIdP
         u48BP1BilVdbQbUVxxPy/N4CNvVoTTqLBy9ZGY5jgur/XohzFTJaV8oU+2o/gT2GuJUo
         sPteViCCsAqaBGMidJc9f0qnngtDgtFQamYwK0Ds9CA1MsW3EgCdX84iU8lE0974LTTe
         tYbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797275036; x=1797879836; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QPA7TXRTUkYEWjYueKw9C6gBgQ0/lvaye9ikcll5wgk=;
        b=HpMRegsAp4brFGoecDwIxMa2ThO6Zt5jPZmjZsst64BVgPmmJLRtufNUGB2kXIlQi9
         QGhXjwVMRF2FrIxto4Vlt57TZqTs3SBK81n8Ng55sCGHClzd/Bs8EyLWF4wuSV9DveCM
         tZ8W+A0uvm/tTLdRfchV/5Wi9Kcc7ZPlEjjYzIs3itsIw21M3nvmKocIs2YgtrYGGiuD
         jgWB0IuY0REWpctdYMRLsbyyRHf73vHobbXtuyUVXNeuQ/DhhZDhmeL3PBFsLbg6n232
         nkxELcy1fISE5GCjYybLHDaP0qA2C0F5E2oCYoPBKdMq+jP782VYnVx9PUU1oLA+HORP
         259A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275036; x=1797879836;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QPA7TXRTUkYEWjYueKw9C6gBgQ0/lvaye9ikcll5wgk=;
        b=cGs+VANj5pW7ilWQur6Lf2hpp585RjQI7SsmzRj8Jn/t/RFPgDz7TqnJIFevMUrK6d
         0JkQxKDth2gKXN8NwlM69TIdbjiiuy4FedjRYQ9chCAxY0C99VNi7B6u0CJVxZYYIHJi
         69qjOB6zuLYU8VSgOgyW6F9qS7KnkQcFKeSwSF8EeMpTV3wpnbfu+E+Q+Gr6Fv00Sx13
         z9xkkrjzgBHSzKB56qMWSpcO148tKut+WaS/SOCxIxo2LQmqrY+y9Ne/lVqnd6LrrYu3
         HOoyrChLtuqM4VrE9Vu8u09rEjIts18BBzp20ceS4ODSDEXMAz2Wsicpdf7QXHOGRzW4
         Nx3g==
X-Forwarded-Encrypted: i=1; AL+hErF6m5c1+dnd4UOJqmNkepWsNK38ltTYhAYtTfSm851/MPURMW2NRdQGLxy2irG5PuRz8BqQMCFlXClEI4nMNLMj@vger.kernel.org
X-Gm-Message-State: APuU4Z8olya8FZpCKXFrGjNYU/gsjK+zymaCbD2SCncGJsO/S7DthODR
	JNTsBPqUB8rylNiPFGfWLLu7JHG1EmyJzIt5PM4dbCkGe2NLukJWuNHd/MyhTj4rkvmsX9HwLmB
	iLWpWUQraTu9CFnxWzfSFUPtSOQb17ypdn64riit1
X-Gm-Gg: AZFdTZcqmXKuv/0n83LUJUIjr2rYwBC6cOFivSVcFU+QzowUiX5g2SXk8wqEBVHm07E
	UqZvV4fXrf+ien8OSI6wVsNP+Y8OifeyBEEypai46whkC/gXRmqN4bnv1LuXev800VDREs2gg/G
	cfnwxIY1kDSEfFfUG5COwoePCvOYkEdu1Jw7ZQVKc1CAcvYDLiSxqtjkeKA1MA0KN8I9lzZ5ZTp
	DaBiupQFPlt6hSrLYipuYlRWXAdyZo70EpCszR2ZtYyVgH6t/XoKMcGvtoiJUyqTgaHye4H3zu9
	Tin4y+BgWQISGWD0mr9msJrFz2AJjduR0TCwVY3nqKzpB0mG/R9N8rX9OV/fUcfZV4jFCEgR7CV
	skXX2dnSfnoIy4Cvay2aVbeC9aMAn0bNH/gNWBq5TlkVu2g/nC4SAuLcHSts2c6lU4FxcwiNIXY
	RskE6ceonmIVCo
X-Received: by 2002:a05:622a:4c16:b0:55e:36eb:dfb1 with SMTP id
 d75a77b69052e-5602f406597mr561661cf.27.1797275035737; Mon, 14 Dec 2026
 11:03:55 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109080126.417161-1-irogers@google.com> <CAP-5=fU8BcGXVUW3J-t+XSR8Yes9TOSopgxiHwnxQKABQgeH6A@mail.gmail.com>
 <2941b630-2514-4453-9d0f-a742a97c426f@broadcom.com>
In-Reply-To: <2941b630-2514-4453-9d0f-a742a97c426f@broadcom.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 14 Dec 2026 11:03:44 -0800
X-Gm-Features: Aa3M54oxZCo7T-dUC85Fxr7xAb6Hs9WwNHr2mZPJVhoUs0ql81xDVmoeLw028Sk
Message-ID: <CAP-5=fWRD0AgdF6v70=t7sStNV8VDf-aJGj4hMLA8S-+aTsD5w@mail.gmail.com>
Subject: Re: [PATCH v19 0/3] perf: Add Raspberry Pi AXI PMU driver
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Dom Cobley <popcornmix@gmail.com>, Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 10:27=E2=80=AFAM Florian Fainelli
<florian.fainelli@broadcom.com> wrote:
>
> Hi Ian,
>
> On 12/13/26 17:38, Ian Rogers wrote:
> > On Mon, Nov 9, 2026 at 12:01=E2=80=AFAM Ian Rogers <irogers@google.com>=
 wrote:
> >>
> >> Motivation & Background
> >> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> Currently, Linux lacks a standard perf-API compatible driver for the
> >> Broadcom AXI bus-watcher performance monitor blocks on Raspberry Pi
> >> platforms (BCM2835, BCM2711, and BCM2712). Prior out-of-tree vendor
> >> solutions relied on custom debugfs nodes and ad-hoc kthreads, preventi=
ng
> >> integration with standard Linux perf tooling (`perf stat`, `perf list`=
,
> >> etc.).
> >
> > Hi,
> >
> > Friendly ping on this v19 series after five weeks:
> > https://lore.kernel.org/linux-perf-users/20261109080126.417161-1-iroger=
s@google.com/
> >
> > Current status:
> > - Patch 1 (dt-bindings) has Rob Herring's Reviewed-by.
> > - All three patches passed Sashiko review with no issues.
> > - Dom Cobley tested v19 across BCM2837 (Pi 3B+), BCM2711 (Pi 4),
> >    BCM2712 C0 (Pi 5), and BCM2712 D0 (Pi 500) on the Raspberry Pi PR,
> >    and another contributor independently reproduced the v18 multiplexin=
g
> >    timer starvation on BCM2712 D0 and verified the v19 fix restores the
> >    100 ms polling cadence:
> >    https://github.com/raspberrypi/linux/pull/7671
> >
> > One note: looking at the list archives, Patch 2/3 (145 KB) did not make
> > it through linux-arm-kernel (likely due to lists.infradead.org's 100 KB
> > message limit), though it is archived on linux-perf-users/devicetree:
> > https://lore.kernel.org/linux-perf-users/20261109080126.417161-3-iroger=
s@google.com/
>
> I am intending to give this a try on the Pi 4 and will let you know how
> it goes. Would appreciate if you could also submit the DTS patches at
> some point?

Hi Florian,

Thanks for testing on the Pi 4! I just sent out a separate 3-patch DTS
series adding the AXI PMU nodes to bcm2835-common.dtsi, bcm2711.dtsi,
and bcm2712.dtsi (with the BCM2711/BCM2712 VPU monitor at 0x7ee00000):
https://lore.kernel.org/lkml/20261214190113.793840-1-irogers@google.com/

Thanks,
Ian

> --
> Florian
