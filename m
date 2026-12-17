Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797483550;
	b=gHaFTgeTAB3hheVIBk5gs8GtnrqO2uf/mYKG8ITJcDJRTAqibYiMqUDePtrkd0YHpvnL
	 yGru5KEX2BAao+8/yyPOCK4vOcTnz4Tfc2eU3DcOkcQ2D6RcxQlnJun09bdmHXYPWtKTF
	 e338Mp2WTBG5pACu2m1yTmHbSla2ySZz9496fj9SgKyimuoTh1GV8P8dqZ4b9Rvd35Oe6
	 95z2SxZFZMI/BLicYfMlkgseWv99r0k9aj0JuCG52RWkHRvEmFf0/Ionx2eWp+KrUji1Y
	 fRs35QPGpclqpyP2SscPgzYKJmkrfTMNuet11unOEjFWECFIcWO90vhlCp5ApjQZnhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UYy3tBdXgn9ogpVMvMwh31xbNVeES6wC1rrLogkV328=;
	b=xshjQcw5gJNfBZhMJjALpRFNuZwjW3OMweAeaXzD1/W7FUf8ktFAl9iG+PP1ORrTvR3P
	 5P5poc/0EER7aRL2OO38gQClpehTSdDCZASiaMBL+VTmWEJ6gRB9XZA29j9LPtDnC4BOo
	 oD4gekimajqSxG+6qB+oLMzEWK5VkUd5Hvplf/+gEmaCahb3/vCOVvaJAuKxytKyDp681
	 nHIEu95Yt59V0fveqg2Y4HJs/2xT/2hUTRY6ZiRTh0KPaQVlWVJL/mvnlrcGh+azxh8w3
	 LPSoa6UjvkWjJ0F2TwdW/7teQs79Raw+T3wwNQUE1GUHbR8n8VMtlneuiW6YaliuUsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mtrGiN+3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC86606A337
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 04:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFC86606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mtrGiN+3
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-54492d8a988so193791cf.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 20:59:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797483549; cv=none;
        d=google.com; s=arc-20260327;
        b=VmPd07jclpdZbj/RH/r5tAVSKWWjfcQRfpQbt6Y+bwnCHlid8zDpxTQ8V4RqBVo/Po
         4S4/IvQ71jb5ZjRWiFfYNutm8E7rtGQzitfTzAEoYdm0wfysQDQ2YMEpJk+0G3uWOJol
         Uf29fTrxS92LXE8uLpuE7e2IdRztkz1OgZwai8FW5JQ8Td/Sbs/6GjpyAw6rNdBcx5o4
         K8xR0M98X/L/Z+wVipMpEI8RS6eK0PcacamtLLax70P1yHUPHx8ms1Nag4mqF+nKzwWl
         p+NXPWJcXgp41Vbf2P4enGhIUv4wbn9GG/YV6VZfl9CCh/w/Eb62V4Qq6qxD80s+GHxG
         9W1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UYy3tBdXgn9ogpVMvMwh31xbNVeES6wC1rrLogkV328=;
        fh=s6Ll8IrwMg8TJpkk4GbgD8GV6UrjUVNsmwKVW3E+U+8=;
        b=MTGxDQCcyPu9T7Cd5Fj1u5TSJMFIZNeuVx8Js+IUx9q6btCNs1rLP2JKZrUdJoR7vN
         Li1Jna82f1CmriNanxEQsAXFVke/B1BdyKzgeNjG1nBgwCWF/gFMHWSV7URsPjhRcl49
         S6YhgjiCdi8I3L/QzBWakDb+WJmAnz/TvfnXXiHcqN16+paYW6YeF2qgWQcInXQpGrfI
         XMoT8QhTxqABIPnG5KChpSq1f7pQMdX2z5GFx6Ta6sYGs+sjyC7c4aYonCgfsAPeTuWY
         sfRxVkHElI75ke6pmd1nd5yedqq0PcT7SgqaiMm7M+/X48Y7eNQEb9HTBIrRWMm4A67V
         +smQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797483549; x=1798088349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UYy3tBdXgn9ogpVMvMwh31xbNVeES6wC1rrLogkV328=;
        b=mtrGiN+3GbCOE1GFNXwYyqJVhXyGM7bdCkSjxrASd21k/C3SKwc/tUzXJcHvtS6eXD
         qdMiMmZe9DWbVH/JIUp23NTDokNrxn/GKZHKS+YKl/XHpPPvjPEUAOOv2+qfeSxNHyV/
         oNOpGMNirJJH6K0hSjHKi+BcwOQ7T5uJKKAkbIXt5EoHc0hnpka7Ty7EsVlvamF9Xo4a
         FHaEjGcv8tFpWZsI+pxMV5LHEGkScjTGf7q+uSopJrM5E0ZEQYizcUOmBjsVoevRy6XH
         ZM6crNEHSA5DwOxoAWuP9Q9szNN3AjpDLiwG7JquP5Z8mFVDrknkShnTOt1PBwQyRluE
         1zWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483549; x=1798088349;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UYy3tBdXgn9ogpVMvMwh31xbNVeES6wC1rrLogkV328=;
        b=RjG+J8bxu9BR7C6iHjXU28FntjF2OnwfzCAUMrcLZrlh/QOti79IF8UVlz2vpi1mVZ
         p8b7HW3d6NVCuNlkaHT8a29WIrGlDYrKZeVqcL5inf5Tc9/KiPhQcPuIA94FJ3mMl6w5
         rWxKm/AUf9KvWLFNCOc7T93dzWGohEoyraoCQ3G91hW2JwD912qdUAo1S2HAZVKjKpNf
         KV/xZQMKrPngAiNq7jc0QsoD2WOVPsbVtFLLJmnpQ4g5yJc/4cpFguxL4PJsftrLe/Re
         bajrMB2BcweOEvOBAN7J1zj85L3S0+ZMwObVDvQJjFSjGZd0Xc3mhhiXvLIQfBY/7pwm
         37AQ==
X-Forwarded-Encrypted: i=1; AL+hErFo1RANwTHNV/QYO2wR6oxZ0oaV4JuevKgukg2S2gwZzDXZbFnmFxftLfPw0hnoR2OCA9A03DmOVrqalaLvre2F@vger.kernel.org
X-Gm-Message-State: AB4q+uEqp0CBglyXSpOY+qQtE9ivQUU5DRnNihj4Rl1esOrSNEvpPNGJ
	VAfuUEDiYhqaVyphYmZEUtV6e5XgA1rNENi0ghOeJUndB/zvevJpWAvKCmB8N/nuIXABw2Q28jd
	hYDzvSh+u48I7wnVNXrZhUNzeVWk1jyvfHcj8czhA
X-Gm-Gg: AZFdTZcBiq23BK1zJmkvdIzxrObnB1bP/Kexm66EXxvLxvn1UBGLUpxpKtstFA6hDNy
	AdiLyxACZNuTTDbv/bOpeR7ecjIsPpAiYricdkg2iuVPKes5dYoQYKEuAe3P3vCXQb7ZWLdTEfz
	42EnzzAh5Nac3CGAIU+3TiLQDMTc4jSE8zTNlX2lHB8mx40gAd9eRdryyztcFUa1oDUnv4ImxRk
	Xg/cczveouIt6Wwn4LAwlnfCYAKXjVe8LYnqQHp3i6jRMHwlSiY+hUPl+hTqKcZkp0sjynTM1yF
	iPWqkhE2tuRb77BcHC5uKtMo/gp+U7LHwfQgizsn+UPLloMBaiOrSLAjlvazlXJuG4vqiPXAFBD
	fjI7eeTGosUJ707q9tEnxGVdccqzdbGEoUCfAlb2EIEXUwLlee0WvLrcRIg==
X-Received: by 2002:a05:622a:480c:b0:531:282:6560 with SMTP id
 d75a77b69052e-5604af1229cmr6682921cf.15.1797483548128; Wed, 16 Dec 2026
 20:59:08 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-21-namhyung@kernel.org>
 <CAP-5=fVFrrdh_Kas2wUmmVimdFqT9Y1fVfPvjYtDwcuaCFUBsA@mail.gmail.com> <ayNp4g674DqYt6G0@google.com>
In-Reply-To: <ayNp4g674DqYt6G0@google.com>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 20:58:56 -0800
X-Gm-Features: Aa3M54qj63kbm4mrfbTsmVdyOkoB6duHXzDGmHFS09EHF7dF79XIVghMAQ7s9zw
Message-ID: <CAP-5=fVv+vVe4Y58Hw-dQ4rMSbpaxc0W-Gdq+VJeLgvBsr7jCA@mail.gmail.com>
Subject: Re: [PATCH v7 20/29] perf dso: Reuse resolved binary_type in unwind
 and intel-pt
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org, 
	Alireza Haghdoost <haghdoost@uber.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:49=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> On Wed, Dec 16, 2026 at 07:46:50PM -0800, Ian Rogers wrote:
> > On Wed, Dec 16, 2026 at 1:04=E2=80=AFPM Namhyung Kim <namhyung@kernel.o=
rg> wrote:
> > >
> > > In __libunwind__find_proc_info(), resolve binary_type once via
> > > dso__find_binary_type() and pass it to read_unwind_spec_eh_frame(),
> > > unwind_spec_ehframe(), and read_unwind_spec_debug_frame() instead of
> > > calling dso__find_binary_type() repeatedly.
> > >
> > > In intel_pt_cache_size(), intel_pt_cache_add() runs after map__load()
> > > and dso__find_binary_type() have resolved binary_type, so read
> > > dso__binary_type() directly instead of re-checking
> > > dso__bintype_searched() via dso__find_binary_type().
> > >
> > > Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> > > Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> > > ---
> > >  tools/perf/util/intel-pt.c         |  3 ++-
> > >  tools/perf/util/unwind-libunwind.c | 27 +++++++++++++++++----------
> > >  2 files changed, 19 insertions(+), 11 deletions(-)
> > >
> > > diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
> > > index a7da72f79563786f..44ab9eb7e489b960 100644
> > > --- a/tools/perf/util/intel-pt.c
> > > +++ b/tools/perf/util/intel-pt.c
> > > @@ -585,7 +585,8 @@ static unsigned int intel_pt_cache_size(struct ds=
o *dso,
> > >  {
> > >         off_t size;
> > >
> > > -       size =3D dso__data_size(dso, machine, dso__find_binary_type(d=
so));
> > > +       /* intel_pt_cache_add() runs after map__load() and dso__find_=
binary_type(). */
> > > +       size =3D dso__data_size(dso, machine, dso__binary_type(dso));
> >
> > So we're changing dso__find_binary_type to dso__binary_type, why not
> > just lazily compute the binary type? What happens when there is >1
> > binary type?
>
> dso__binary_type() is cheaper than dso__find_binary_type() and we know
> it's already computed at this point.
>
> Again, this is specific to *binary* type... sorry for the confusion.

Don't all files contain binary data? :-) Is binary a synonym for text,
or code, .. is debug information not binary? I guess the naming is a
legacy thing, perhaps some kernel-doc could clarify this.

Thanks,
Ian

> Thanks,
> Namhyung
>
