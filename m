Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797289673;
	b=CsHysxwyDjNtlqRXWZDG+NGUy9kPwtTbRJCiJ8FM0W/XdUEpPCq3SL4fZSkl3dkHc09m
	 0LXXJ15U3KpkTBev8QVKBmtJ3Bp7XCVblflFY8B5IEKk7WgDOXx5ekPb09f0Exb4ObB/C
	 YccTcDeUSx1Qt8OGF3v4Ba9aD6i2fvgl8zSoKHAywunMmb0cAc4rWVVEXIsh/F+Mbi8Ch
	 LPkPxXi5zCl2z9rZYT2gjReZFhmptTa+fETLDJ57qL42SVKlLYVpmWb6M5O9Hi7A8klEg
	 QbsPq2Zt8QjYcfHLr6DqriH/ftjxy2LZdfzWmZ72RIrCx39ZOCmj815jXy6S2HBXNow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OJZp9roR6x8FHmkXopzqGfnhz3RSVwT+QVTSPRoTSZ4=;
	b=xTwBPtifhbii/2W076BXuLS6mSo0Qlu91sN5zHIPbe4AL/byxOtEHFcjoznGgF9oQbRZ
	 tblpDQfzSWH/vMqgdqbfQU0n1JYjfGFH+9/ZZ+iegmpPXeatIPhxlzHXm3C/ippyaY0aX
	 FutioEjIviQXbSTjGLh1tlJTPXYYdJsevqck5Ps6wiwR3DKriPY/7NufHTATnIq5mAHUU
	 G9L617he1ZHV63DXPXHFWDJ83WYjmH9HhuYCeTIaxBux2k28hu08oc0PptO3cpUOlvE4j
	 4J72jSOjsOKjSnfUdQH/D0v2kXKAB1W+0Y6JXROYmOGBMrLVRrVbJEt/KVHoaI52XSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VD7QYP2u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B78606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18B78606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VD7QYP2u
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ffcf160dso129455c88.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:07:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797289672; cv=none;
        d=google.com; s=arc-20260327;
        b=e0t8oNRw7cXUnr9JFJlnEp1MAYtS/NvMGCUTvaaH5joxsbdCQfogwZ/l2hgpqmC7Jb
         GHbaslIBUJaE6E8Cu6nuW1RdSz586dgfNhBowhYw4qfcprdREJ3aL2CFBvVHRNyIRKT/
         7+1MazkNT+2lI4c4VmFMf9fatl6DlUHC7+ap7x5YFF9NC/oucZM9McU8B7WPAH0gd4XJ
         mEFc7OheK0zhR/E70Akg9LcPGCTUMhQ+O0cFh9D3Jv4+f3ZGnPZtQXs4Q5S0mmBaLPcB
         JDk7CN79lwcZaJATXjqd6XEJJUag1qBuQd1uG8Yjf7kOKw/woHvsEs889/mJWaNdy36T
         k3aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OJZp9roR6x8FHmkXopzqGfnhz3RSVwT+QVTSPRoTSZ4=;
        fh=jDs5XJ/KIgAYl8mbH0KO7mlPayQTmSArWzd6+0HoUnE=;
        b=m/rxneSsJkH6O7L05Pyu9QCSPmBU9nWIH3oaustiphCA/8DGk4lsKd8sTrJVVjFOn5
         1OwOw4V6VmR24GcxZ8rbwMBzQYxSsIVnTWde3uCvwxNe2aVVMXWzPwY99UD2DaIlMDcL
         A8UBsLzmKxdbiW44IYRO8vMUNoP9tdtxW8R0p3VZASsA/jwVlC1S7au9HKZfsfcREDkj
         TEdcgNw49ZDSLE7KQylM4cPheq0mXpZtcSX9a6nEYm9K/5JaBN3+wUcGuiTUTzWJu/SE
         e0RVWRzY+9fo+epumj52Y8rMKvE+hYVSk23QxEDFQKtgcYvlzqeLY88f/rq6DY3NtS5k
         BCfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797289672; x=1797894472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OJZp9roR6x8FHmkXopzqGfnhz3RSVwT+QVTSPRoTSZ4=;
        b=VD7QYP2uw5WxxwB5e+z9COc/tYDZwgAaSOA3rWUXhi/4+z4iBFQBt/RURTUZic7WLO
         ysNRs9AfXJKpGFZtEDmKg63m586+AU/9EHX/xzZUaTzq5gQ4gBTfDpwu1KTpYKWglsKV
         1FxqIbfUCyJcfqiV6BqI0k4/wq3OAx50sae6p7UrOhSBgo6RNl/dlPdftNmHBR9gE+Hs
         Qj417ht563S4YUjefxZzLMct6j4i/gHGz+Y5BrsrR3R5e/bXvGBeajG5WY+Ud6Hoqg9r
         pbyfpulKl9VLxgDtYu20fzk+lk8ZWlGyorl+AjVpmxRjjS2pvSS8qc7k9aodfmtLkITM
         klGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289672; x=1797894472;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OJZp9roR6x8FHmkXopzqGfnhz3RSVwT+QVTSPRoTSZ4=;
        b=Z5TpHH7m59ZvEiudFcCDBaSQrL9tti2qnWryNYEz5bA+9GQv7CeBcIEiv3wmVZjGA5
         7rBqwFVpV8wu/QRckDZRx9fDoLjCjvSk5Hyz1Gjwt90kDKkfboCW4IUM+gUrwVEXv7BU
         /i2eArCbtag8c99v0ahcAAkcAOjgH2S0BgHyY4+tx00YFI6m+oqX9vmEsS+ZbXNpjNtA
         cI/UING3tUDkOSo1P/2Tdya+5x0JWrXRmQFaDk6bR1VvKUghXwzTC//ZoMJk+j9Gd2t0
         GWvg75rNDINsokiRlG+3HO/p9eHj86YDytERkcX7Nweal3cBhxAJxiC7/8t/nX0dTOHW
         xMDg==
X-Forwarded-Encrypted: i=1; AL+hErGPWgPbZN3wjmWZgz5FUmE3EZyK1OsX1tW5wmaRey+In+EZWeO5LM77XhMoMiyxEIqW3u4QwEqiWpRwqIGjXLPy@vger.kernel.org
X-Gm-Message-State: APuU4Z+e+XIg81c592pjimsqm095sV4cZupBVPAvc8ItgosX5HqjRm4N
	uQ+DmdHhAYk+G+yNSKec0OovMcXOs0jev5K4xagSvy2a4yTq+2gQANefrVHUBx5Vb3jEHD10MnF
	coCkhxBNkBFphKwbKLwLySU41mrYKHcIptKlv0Wsp
X-Gm-Gg: AZFdTZdAfEoUDL3sMSNtk9XYC2cJFtOrRy/Rwa9bMzSA2jyUS9fqJTTXAOS/Xpw93nB
	SQABnsL1wIqVf1jJTox9P8TaBV/G62gR6UMpuIwP9x677IeOFzAAvJxuCzZaoC9rlWYVP4vkMqG
	zaTuH+573exBjac0yEC8fKZZgBrUMYx8tbUUWkIrxci6tFVIG7iigXEbqFwNMqFUuzZ8kk0jqxr
	rbOWkdGvv7CgfnqVjX6heQpOVMj4M/2JpNS0ScApD3B0ddxpNfk0d4VBnLeHD2QuDpiBFvTEEhE
	kaK67EWnqcrEGnD95WG0TqHAQEqKIapXj9M8AZsthFnrQusfOB1MQHBw6PbmkbsG5WKevk7ISq/
	u1a9xyLUXmG+77TmJ39rthXKAkUICFnhClChLCTM04wjU+JFUlBRFGprC
X-Received: by 2002:a05:701b:240e:b0:1b6:2c3f:d952 with SMTP id
 a92af1059eb24-1b62c3fda7emr4929753c88.7.1797289671392; Mon, 14 Dec 2026
 15:07:51 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208003233.2129953-1-ctshao@google.com> <MW4PR12MB6777AD04945DDCFFD7B6530FA0502@MW4PR12MB6777.namprd12.prod.outlook.com>
In-Reply-To: <MW4PR12MB6777AD04945DDCFFD7B6530FA0502@MW4PR12MB6777.namprd12.prod.outlook.com>
From: Chun-Tse Shao <ctshao@google.com>
Date: Mon, 14 Dec 2026 15:07:14 -0800
X-Gm-Features: Aa3M54rPZ-RvnPjEitC53twFchgQfIcdBC4kxVsd-QTYscZNBV6qNyCX-tCdUwk
Message-ID: <CAJpZYjWMi2MZEg1d_DaOqhhG0_y+h-PUNGRZimoTkBttV9Gqfw@mail.gmail.com>
Subject: Re: [PATCH] perf vendor events arm64: Add Tegra410 UCF SLC read
 hit/miss metrics
To: Besar Wicaksono <bwicaksono@nvidia.com>
Cc: Stephane Eranian <eranian@google.com>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, John Garry <john.garry@linux.dev>, 
	Will Deacon <will@kernel.org>, James Clark <james.clark@linaro.org>, 
	Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@linux.dev>, 
	"linux-perf-users@vger.kernel.org" <linux-perf-users@vger.kernel.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Ian Rogers <irogers@google.com>, Matt Ochs <mochs@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 9:10=E2=80=AFAM Besar Wicaksono <bwicaksono@nvidia.=
com> wrote:
>
>
>
> > -----Original Message-----
> > From: Chun-Tse Shao <ctshao@google.com>
> > Sent: Tuesday, December 8, 2026 12:33 AM
> > To: Peter Zijlstra <peterz@infradead.org>; Ingo Molnar
> > <mingo@redhat.com>; Arnaldo Carvalho de Melo <acme@kernel.org>;
> > Namhyung Kim <namhyung@kernel.org>; Ian Rogers
> > <irogers@google.com>
> > Cc: Besar Wicaksono <bwicaksono@nvidia.com>; Stephane Eranian
> > <eranian@google.com>; Mark Rutland <mark.rutland@arm.com>;
> > Alexander Shishkin <alexander.shishkin@linux.intel.com>; Jiri Olsa
> > <jolsa@kernel.org>; Adrian Hunter <adrian.hunter@intel.com>; John Garry
> > <john.garry@linux.dev>; Will Deacon <will@kernel.org>; James Clark
> > <james.clark@linaro.org>; Mike Leach <mike.leach@arm.com>; Leo Yan
> > <leo.yan@linux.dev>; linux-perf-users@vger.kernel.org; linux-arm-
> > kernel@lists.infradead.org; linux-kernel@vger.kernel.org; Chun-Tse Shao
> > <ctshao@google.com>
> > Subject: [PATCH] perf vendor events arm64: Add Tegra410 UCF SLC read
> > hit/miss metrics
> >
> >
> > Add L3 (System Level Cache, SLC) read access rate, hit rate, and miss
> > rate metrics to NVIDIA Tegra410's uncore-ucf.json using
> > UCF_SLC_ACCESS_RD
> > and UCF_SLC_HIT_RD. On Tegra410, the SLC in the Unified Coherence Fabri=
c
> > (UCF) serves as the per-socket unified L3 cache.
> >
> > The metrics are placed in MetricGroup "UCF_SLC;l3":
> >
> >   ucf_slc_rd_accesses: L3 (SLC) read accesses per second.
> >   ucf_slc_rd_hit_rate: L3 (SLC) read hit rate (%).
> >   ucf_slc_rd_miss_rate: L3 (SLC) read miss rate (%).
> >
> > Clamp the denominator of ucf_slc_rd_hit_rate and ucf_slc_rd_miss_rate t=
o
> > max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) so hit rate stays <=3D 100% and
> > miss
> > rate stays >=3D 0% under counter multiplexing or boundary skew, while
> > keeping ucf_slc_rd_accesses on the single event UCF_SLC_ACCESS_RD.
> >
> > Signed-off-by: Chun-Tse Shao <ctshao@google.com>
> > ---
> >  .../arch/arm64/nvidia/t410/uncore-ucf.json    | 27
> > +++++++++++++++++++
> >  1 file changed, 27 insertions(+)
> >
> > diff --git a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-
> > ucf.json b/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-
> > ucf.json
> > index 9cb964f7c53d..8df2498da49b 100644
> > --- a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
> > +++ b/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
> > @@ -760,5 +760,32 @@
> >          "BriefDescription": "Average SLC-to-memory write bandwidth for
> > remote memory, for traffic initiated by a remote socket.",
> >          "PublicDescription": "Average SLC-to-memory write bandwidth fo=
r
> > remote memory, for traffic initiated by a remote socket. Includes write=
-
> > backs, attributed as described for UCF_SLC_WB. Data-bearing snoop
> > responses to evictions by a home SLC in another socket or a connected
> > GPU's GL2 are not counted (see UCF_SLC_WB).",
> >          "Unit": "nvidia_ucf_pmu_"
> > +    },
> > +    {
> > +        "MetricName": "ucf_slc_rd_accesses",
>
> This can be read as a count. How about ucf_slc_rd_access_rate?
>
> > +        "MetricGroup": "UCF_SLC;l3",
> > +        "MetricExpr": "d_ratio(UCF_SLC_ACCESS_RD, duration_time)",
> > +        "ScaleUnit": "1accesses per sec",
>
> Could we use "1requests per sec" to match the description below?
>
> > +        "BriefDescription": "Average L3 (SLC) read accesses per second=
.",
> > +        "PublicDescription": "Average L3 (System Level Cache, SLC) rea=
d
> > accesses per second across all sources and destinations. On Tegra410, t=
he
> > SLC in the UCF serves as the per-socket unified L3 cache.",
>
> Both descriptions can be read as accesses made by the SLC. May I suggest:
>
>   Brief: "Average rate of inbound read requests to the SLC (L3 cache)."
>   Public: "Average rate of inbound read requests to the SLC (L3 cache), i=
n
>   requests per second, across...
>
> The other two metrics have the same ambiguity. Maybe rephrase it with:
> "Percentage of inbound read requests across all sources and
> destinations that hit/miss the SLC (L3 cache) ..."
>
> > +        "Unit": "nvidia_ucf_pmu_"
> > +    },
> > +    {
> > +        "MetricName": "ucf_slc_rd_hit_rate",
> > +        "MetricGroup": "UCF_SLC;l3",
> > +        "MetricExpr": "d_ratio(UCF_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD,
> > UCF_SLC_HIT_RD))",
> > +        "ScaleUnit": "100%",
> > +        "BriefDescription": "L3 (SLC) read hit rate.",
> > +        "PublicDescription": "Percentage of L3 (System Level Cache, SL=
C) read
> > requests across all sources and destinations that hit in the SLC's L3 c=
ache or
> > in a peer requester cache.",
> > +        "Unit": "nvidia_ucf_pmu_"
> > +    },
> > +    {
> > +        "MetricName": "ucf_slc_rd_miss_rate",
> > +        "MetricGroup": "UCF_SLC;l3",
> > +        "MetricExpr": "d_ratio(max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) =
-
> > UCF_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD))",
> > +        "ScaleUnit": "100%",
> > +        "BriefDescription": "L3 (SLC) read miss rate.",
> > +        "PublicDescription": "Percentage of L3 (System Level Cache, SL=
C) read
> > requests across all sources and destinations that miss in the SLC's L3 =
cache
> > and peer requester caches.",
> > +        "Unit": "nvidia_ucf_pmu_"
> >      }
>
> Since hit/miss are percentages, how about replacing "rate" with "ratio", =
i.e
> ucf_slc_rd_hit_ratio and ucf_slc_rd_miss_ratio?
> And on the brief description, e.g: "Hit ratio of inbound read requests to=
 the SLC..."
>
> Regards,
> Besar

Thanks for your review, Besar. Please check the v2 patch:
lore.kernel.org/20261214230214.1487114-1-ctshao@google.com/
>
> >  ]
> > --
> > 2.56.1.987.g2ec0ab4260-goog
>
