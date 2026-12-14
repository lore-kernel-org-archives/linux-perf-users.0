Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797258956;
	b=tr6I5ZmD/OT4qeDmZwx8xWrfOBKf8DBS0zo4pl7MgDXdBvEEQtkgDUY7oj0TgCuaFoBn
	 gbpvEJKc8owFNP07BIvaVD/B1wZzuNHUApJKFDcA/u/euk5GNhSIZ0INfiC66tMuspSzP
	 sgo7jXB42ddCJ8OlrKXa7oxutOYYNaZc4Kxym48NAVcCulqTixIen7FrgU4e05w2Q2i2a
	 o6oG6TdmqCE5TmotfVyAL7ZAJ67CLfccBsbmd0Mi0hAOXLmV6rlfTizfGSm0k52987OH2
	 Ec4jXGDeXzp3iXoQcKvlpjaTg88PCvhNKN6r/Ay2136EOQwvhHOSL51Vl1oihfXHNig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=91ejeMVeGuJJNLodepNH87UzY90q6XDnU6ceac2xs5w=;
	b=e4+TMWp53aR+eiVi9pHRWdrmjeG7ncGhNdJPjB8D0Q3J/dEMeWq6xhjjxVDqi3x1WR6R
	 4SmGshXfrq/jluktZ2sVAPjvkCKw/GFAUBbfcMZEsAO5foqWHM/Kqs6gQB913xgR4lZ3C
	 2vWv+nqu4jALPeYPUc8CPRGIXfcSge9BM5+zj+ac9SqKZb3vjbk41xv8S3I1dlDko9uGV
	 cLhAR/hVlEYultI29y9hlByan9A5P1DEqheImfG4+uyM1X2xRA4eFI+2bF53jjh+GCVuM
	 2mSKoFQcV0qAlC291TZm4cfx0kp2yDCLMHch9psB0uvh5qp/uQymZFX23lmteGDcqHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l82UV/3n";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.135
Received: from mail-qv2-f7.google.com (mail-qv2-f7.google.com [74.125.230.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00FF60A2610
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 14:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B00FF60A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l82UV/3n
Received: by mail-qv2-f7.google.com with SMTP id 6a1803df08f44-9211e21135cso9646776d6.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 06:35:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797258955; cv=none;
        d=google.com; s=arc-20260327;
        b=ZQkUcjT+lDEAXwgqiTXVHSKJDsuVJbfcW5jmjcCjpu/rzcG0AtgiKpCylyvojrwrl5
         IDJ+XTmkp9DQ/KEFIHuL0NCh6afSrHJL4C5jTG97ex4U95W+uXPnthWTsELJN7smYOt8
         xtU5nAlJy2ZtM1xe4ho4Ouv8u+ibszA1LLZvKtjoW55tPHL1vbEMuwD4lpTjb+jUo+Nw
         lQ+6AbM9rzfWUk5INSd8Y6mJmCc0LuV45Ow5g6qY7pWVV4PMy6wCXuvq3qHnCk9eU+e+
         qPXbnRRkr5pJuIhEuetiucZgl/s69PuTgGTIG2uqbTM7c0u+Raba058pVR6YaWweJYgz
         HwDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=91ejeMVeGuJJNLodepNH87UzY90q6XDnU6ceac2xs5w=;
        fh=8BWKtewX5KUKq22lG5TTy76/YrGgAlkIrFGW4jvTV+I=;
        b=jMCbkqWNELeUPOdQbdqKrUtgnhwnmaIn256j7LWkRCT5gN3Tz4Dc1fxgZGBuUxrPQL
         3EmIpgN29Iz/1Opvbmjf9AgVDlr4+ERKeCFWBrBV4FwlqrwjXZ1GH3tkbFUMmhtuUayN
         xInjZvVqARgUT3KU6w1zDfn1gBBK9VbHNTYYuDi95Of9ormG3CToPnXrGSZVle1j4pcE
         NfjXaELrL5+uIQC4rBe1dj0Ak+93PKueaspFDngrVvCfaDpoQ6YoP5qC8A1y+p219VsO
         L5RoKv1cu8s32s/5PYOISyPp5LfW9D03fxrmeJaN3PxjnLdb/djpvju88k5CaxaLblWD
         OucA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797258955; x=1797863755; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=91ejeMVeGuJJNLodepNH87UzY90q6XDnU6ceac2xs5w=;
        b=l82UV/3nQb/49fpB/MIqdcmtAIZDgT/qpb2m3Wj0LbcOdLYNHr1l5jCI2JnXlcXcLJ
         hT8V1v+IfDvXQWgeXwwhvej6TUIBWO4i6Oq8XxPvWQ/V00fYe1+wp7DzwjzCEvHUkeRI
         ZHFVluvtnvu8EFHmXDnjiAiXEPOZttzWnAvhJUsmXzsPGRQlc+mCrh+c+BMNHfFoWaTc
         ReenPa+xkRmPEB+CNoZlvijYYTTJpi4hzAIPSedUq97WbXLa8BvnUprPNqsMUmJs5Yci
         dQO0cGwfhtqXWNJdEKiCP7FRvK3hG0l2Vas4oyHKsrbEGgmxASUEf+ApRwkjq1Hqjjfx
         8hAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258955; x=1797863755;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=91ejeMVeGuJJNLodepNH87UzY90q6XDnU6ceac2xs5w=;
        b=oyIIXGdqFUM8Dc0lDU9KDNx/Znhuseh7Cl3zX2YgpCVvwW4psqSluMiKhd362hyJVj
         3tb/oLh0ACsTOQY7my9A/t+ThttEU5O/V3uWlxbclXLWeFd4B5ks7fKTJf8+RRiXiSaL
         i0b+gHCFGyqOTTPriSny0Jo1MCHEcvAAe8+KOgrKSxo89M6KCwpwsvvLS0cBcK8sLCRD
         H1yNZVtTwECfoVvsfaYn3j3fwbgZElBA0D7WsUyMvdvhBdK4XeIw7dalj93UzAqEcSSW
         1SlwGzL38Nx2OJfASqRWbzGdzC1zW0I5/zxDdEP9gvrcqR96J+BN7w3lfuiZAB3VHM0X
         nNiQ==
X-Forwarded-Encrypted: i=1; AL+hErE4KJ/yhiEcTZOjIopJMPIpx8a5O4f/VZUptjv74VShqPp2fxlkGhz4dv+AZbMMRREHKXZE8v1GQPCDbmies8R9@vger.kernel.org
X-Gm-Message-State: AB4q+uFIy7g4eHWizZy6edqt2ekW16SoqgmUe8YOdCVVU64uMv2KQxJI
	5Vhn9sQkMi6C1/5qzONVpFqMs/e+bZ2CiSqxEL6nVn0TwgdewUPLAViLMR+njNv3g/YZPSCu0YJ
	6I2dt1vNjUsQgHPR+/bIOO4vDLmRPJsg=
X-Gm-Gg: AZFdTZdx9Ag5nziqh9+RH3XswExbfLlOfsY3lyIn6jFXy/PueKi/rMyNjOhIy4sZdwc
	JXec5+BtzolxOozm1+4gSx0794szFos76QiwyIshqya/2RESfXp00JdDVcVRWdYytgyHID0+1ZR
	D4qtarCZHYMTnTVxuexWm/1Apa99/ScIQ0uJ0XGTk4g7EU00ACOIAjL08dj5w2hwId4WyWnt0tF
	ypgnC3dRkmhVsYJS33G9T9pU61WqYJPB/AIbnQCTAI5gCp0XBra5ZaWRtAxOtxqAAHUTYwWxNB3
	CxTa+srIklB8LjkZxXRnA1tyxCE1h59mPnsHnJw57YjobV1+lraXbLp6uekEvuuYLR0HobV+XmU
	EP3y/JRH9RQluwp0m5FzsImOOQOHnQ3G4iAD+shxMaIqTYGgOIa2K75sqY2JU
X-Received: by 2002:ad4:5c66:0:b0:923:d170:c3b8 with SMTP id
 6a1803df08f44-9241e29f4bbmr3423976d6.18.1797258954630; Mon, 14 Dec 2026
 06:35:54 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214030749.1724864-1-thaumy.love@gmail.com> <20261214102633.GM2668804@noisy.programming.kicks-ass.net>
In-Reply-To: <20261214102633.GM2668804@noisy.programming.kicks-ass.net>
From: Thaumy <thaumy.love@gmail.com>
Date: Mon, 14 Dec 2026 22:35:42 +0800
X-Gm-Features: Aa3M54r-dtL9Uab-BUsor9BlGzwwOS9j6DqLxEppygscNls90nRLx5jpLyLENhY
Message-ID: <CAKTNovFvkwed-9BBPBb4ST1V2hqXwqOXrENU7HyRUxV3qLXgTQ@mail.gmail.com>
Subject: Re: [PATCH RESEND] perf/core: Preserve the hardware index field for
 missing branch stacks
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 6:26=E2=80=AFPM Peter Zijlstra <peterz@infradead.or=
g> wrote:
> I'm thinking this here needs a Fixes tag?
>
> Is bbfd5e4fab63 ("perf/core: Add new branch sample type for HW index of r=
aw branch records")
>
> Correct?

Yes, that's correct. Please add:

Fixes: bbfd5e4fab63 ("perf/core: Add new branch sample type for HW
index of raw branch records")

Thanks.
