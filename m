Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796841365;
	b=PPMEtrMM3+cVosB3f1vHvtNdBAsdK22YiOczKBXKrSnEe9btJq8xWMer1GWLQ4nBF0SR
	 LZELIG35YSiohH0cyZa1hCz1UPsRHlg7O/qCDJ3QaXYwhCKZ6rOTi441ua+DCQg2/50q9
	 rmjtZ20NQCNKqN+RUHQm40MYP/WGlk5B/YDocr5f8z7ao9hINFKIT2hqlr18VeLV40qeD
	 XUDHUqFAdzVIvB5Q9VlOp9NvZOdyKUua9+J+IXl/Az3upfP9VHGwFQbf+faAg/3DJYS1P
	 pZhltOnVGbZl1tZBaZBkhIeNGaFn8OU5V0bpt4572a1IZ/UrM8dLVBddrsYmOuDQuHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lFQelmPTzgiWEsGjpl2OD+6eQ8iR9zv1VdphvDmRZT0=;
	b=pZpEbT62YhbJzdJMBM3iLAuh/a9NBE7/VXd1rrayhC3+z9QiPksoGy/xnshaAOnzq2QN
	 IoLkabKwDFVLUIIvaK0vOqiXRoQXNIYMrhNfV4gEfnW5apOViFQqOF7RKkMrmv/U2P3+I
	 HbRz2u1CYieXwze9zN+Ky/BR2m/qbhL2VTdI7JLFIz1SAyC2P3iJS5Xb6Lu8kqZ2k/jFI
	 dOYKYcx4oPNbBYh+11toKUcMaBDHEHBFddxe+QwVHhLHE2g70PBZ+Y8ih02I33zH+7KZq
	 UoFpq1R4UwNkjPDhMlGsoYQFnX2WwHJVoaWmCDk1Tp8IiiWratwNtlHUmg8it/l/W1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CxDN5TyH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633BC606A6A0
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 18:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 633BC606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CxDN5TyH
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-54492d8a988so20471cf.0
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 10:36:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796841364; cv=none;
        d=google.com; s=arc-20260327;
        b=j8bMe86YDOGuFu8OEwTMw9OGijIbsFYj7S6PU0SpN2R69Wx0JwaKoH5HA/JsnTF2aJ
         NFdkez95wql9onHsWgpM/8QDJ/a3BTa6WydkBTBSCkv2WSryn/cDRAuCrDsjJNe+qB/P
         nxNXrW+Qggi6napZNbCRLMlE0IiwHmQCB95lJq4kqKaJ/nSOfSrZHI1VXRsBk1Mo+qTL
         aUI0UXKNz/TE9mSaMLRo3N1S8B9qbbMpo4GsKTwIN8BvW4F5hedInKv+DrVXIZewwt0k
         GOhA4dvuQ5aQ4tdayMyC+7142v0qJ2G2UNUYOBpBCehyR6hPwArrf8e0elBR40caIKyg
         05Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lFQelmPTzgiWEsGjpl2OD+6eQ8iR9zv1VdphvDmRZT0=;
        fh=c1/Bc8bBq4L/da110ST3Fal9DBeOFaEGVyukGrwChNc=;
        b=FxsNl9MTORaOzbT5loIwBDfZmSQEjcV0A2Lnxiu3X+aeOeuMEiYwiJrI8j+afrkCrM
         3yl2ZdrDlGdaixDQwbWL+TLBsHKGeRs+yI5KOZzZLH51pzU/HRSBLtG/vGiL8V4LTJgL
         HWca0CpvBzWjo1n33MuXtZYoHQQponrrjyfL/MyHGr15AGHzwR6qAgUnObPV3TMm06zc
         12aZngWk3BwVNz+LSUwJqykq3Fg5Vu98F7KK173kNbt2b/xa+MvQS4Ljguk7KPvuaw/A
         eGd5KzgVLelfasp7cYhJVtrVDfVuI7S2GOSAvemIHJZddRW2UJjMHoNoJpuJDQUT65ii
         2ZAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841364; x=1797446164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lFQelmPTzgiWEsGjpl2OD+6eQ8iR9zv1VdphvDmRZT0=;
        b=CxDN5TyHs7qzgu0Z6AOzoiO3+iXn2j5mqZPF7436j69Pbr9kh2mVxHeJRBKssq/k4w
         tk1YN+jGlJDCPv01ffyXJvcHRXJ7RvFVRrupkQ9NYkgbarMnF2uFoM8AFxIF3pcSwaaY
         U7oTCWW7Yh0AhGAMVF2csrfE91xR7afKJ3P9ycfFpq+5kH2UDvDjjtSwV8oP0Z8464kx
         4Ekgg9fN2dibTf8LFwJLS2ulj0pk8EG9TLTpzNLtRA49xyQaP9LfmnlKU8VTlubrFBbS
         BvJ2omAb6fo4a9QJ3JxrhTy5KegbHJLHg7Nh3eAlvt9ceYeqFlTIY9bd9hwr8G9xraDi
         FXrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841364; x=1797446164;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lFQelmPTzgiWEsGjpl2OD+6eQ8iR9zv1VdphvDmRZT0=;
        b=Cq4Cx9IrXXG13q1PSQqOHG0PQvZGeADNvKDMoZI94tfZd155ATez/2gboYSiv1tiHf
         Q5PlpfqHv8ORfZajpvYAtLURAeWiWIZA9LXXm32Oe+kQ31mTX1kjyYP2KW0RZbljqFjH
         pj/JIOQ2YoRP38dlNgyrbkx7sIX/160Ln+rUuF2b3OiQazB2EIAs4erL6roBPVZlQFzf
         GRkbB/SJR6WvjkHB6fK6q2vDZoDPzcnGtJZb9llZjjkxv8HVvHiqIhvckRQ1HGL4MjaD
         laJzYdfYNqivbROFtefFSKzhDWdevwkprfbGtQ8CRIMpZ99NoIctsAWIZO4JOI2aOk6c
         BNAA==
X-Forwarded-Encrypted: i=1; AL+hErFnH4rdbC0IcnYg8pc0P0cy5qlVVz0KxqqapIpQwuZ+C7Emxp+43ieU8r4zhZG5sBF5HU4BwOTwhhxq6S4u5Y8f@vger.kernel.org
X-Gm-Message-State: APuU4Z9RbCkScSHY82dIde7OsocmzfSL82sKFc7+9wg8pwkyCFxJiyML
	g+JuPYYMU/pxMA2YtmLzm4N2rpnZUEIiJmO3+tSoO5UfVdJH74k0CmmS5czjmQHjORnWf8ZRQxK
	Pk8iZ/GRkz6+OHgutve/WEbhG1kclLJJ+h8+vVucG
X-Gm-Gg: AZFdTZcn776BEjd9pNLDeUj4t3WQR4MbuJcIGEGX7Z3siEfIbor0gxUzVR6iH2PAqge
	pRiHpD4WUpRjzNKWNSqyukhaUOOpTA+cqQyxzR83FohTCjY58L/wPO1kgkGRU/ejI7dSdHGU4Aq
	iPSUXgRhqDHfBTeyJ5XIhxa4/9xMMrCorViozBeT3RMVgLkmHLjXyw4ePJ/lhZYRQOTrC0g+4MA
	dfEud6cJVxcNUUYJpn542g55zGlWgTJLOH07GZbUlJHCgULCL/1hYeG/wJE8cAvpzGoUURyUjSv
	tirZ7uI/YY3ineWjM0KGh7NSNFZywFIxNLr0IX8kD9YOxkBfLZnLBgnTs3T6QXi901E3JTR04Ys
	0Zcui4kjurUzRzZNy19XB1VK6IHP3nH30DPqOQhfZtfzCsLxfqj7qzjed21vK1RJFe1RgDdoutq
	/i0OWvXz3TnZrA
X-Received: by 2002:a05:622a:4c0f:b0:532:9220:a9ae with SMTP id
 d75a77b69052e-55e8b1d509emr410271cf.6.1796841363280; Wed, 09 Dec 2026
 10:36:03 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207025812.925633-1-irogers@google.com> <axj-w89xvqxgqaXB@google.com>
In-Reply-To: <axj-w89xvqxgqaXB@google.com>
From: Ian Rogers <irogers@google.com>
Date: Wed, 9 Dec 2026 10:35:51 -0800
X-Gm-Features: Aa3M54qKAv7HwYdeqBbEfh6zML08S2BgqJwKMG2NFv2N1eqcM8RdIppfBqGdGgs
Message-ID: <CAP-5=fV1+8kD3tDdxA8pK4MAXn9+Mw3-CAk5ciy_PE8qa3wVjw@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] perf test: Structure shell test suites and
 remove perftool-testsuite drivers
To: Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Leo Yan <leo.yan@arm.com>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 11:09=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
> Nice, now I can see it has subtests.
>
>   $ sudo perf test -S base_probe
>   202: base_probe                                                        =
   :
>   202.1: perf_probe :: Reject denylisted probes                          =
   : Ok
>   202.2: perf_probe :: Add probes, list and remove them                  =
   : Ok
>   202.3: perf_probe :: Basic perf probe functionality                    =
   : Ok
>   202.4: perf_probe :: Reject invalid options                            =
   : Ok
>   202.5: perf_probe :: Check patterns for line semantics                 =
   : Ok
>
>   =3D=3D=3D Test Summary =3D=3D=3D
>   Passed main tests : 0
>   Passed subtests   : 5
>   Skipped tests     : 0
>   Timed out tests   : 0
>   Failed tests      : 0

Thanks! There is also parallel execution of some parts of the test,
bringing down overall testing time. There were 2 follow on patches
from this series if you could take a look:
https://lore.kernel.org/linux-perf-users/20261207215132.1626163-1-irogers@g=
oogle.com/

Thanks,
Ian

> Thanks,
> Namhyung
>
