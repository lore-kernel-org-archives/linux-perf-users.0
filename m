Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796662890;
	b=naBfwP28ZSkS86MNVWaePmwcJ1tcZNCcYxulQ34hKldhNZhggsOEzzp0hZYGq22CKOit
	 bVDRtiQRAwOAmnV1zmka74Cwy3MitemHDRadaJHPJnZqFTFctV0O/0PnZMKUVQmbMY7dz
	 b7y8A0JdvcJJ30anYLOIXTVdJqGK8FXtMsQVPomyMVyKjcF7eMhbP1w1o1k1+mVm47n1W
	 b3bI4Vl7QnhrS64JadQSgedd0gIAXW+BvMk8b0Qa7w30kJDRo0mP9stpYGtXbLdrNHeUO
	 mx8xdfAJRiSBTP6tROJfaR+eGBnvqxSDO217VnjJ6bnL29o1lihEL6ejusFEjCGqqiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XfBUnZne6K3ajRfVUFU3oPkBAitKUGXugQqWSa8CZW0=;
	b=LSTJA9vDHK2B5Pq6c6puqPHiQg4gt10KeMBS1lZrzsddVSlOfVuSF2zDjy0f+prolGLd
	 0yOMGJqQm6y/WvgEkfztSUoVu7S9TnDp+qFgdav0Gl2LySXMvSEAetWcOjBFphMfUU1+D
	 oMGej31cmTcEXkD+6x81OjNxflt5Azn/zEiY2SSVvyjX/C53UO1KkApgv9nx/P/6UXaWP
	 3kR/fl753ryz3oZuW5wtcWNWSkPp2NG4owBPULDrpd4LTzVwlg9ZcMdabLIbTy9uuRzt4
	 0vRk+dumpGzuWPimNea7fE+ZsjV2PJBotYLL+/yCCThQpHDHSR9DyXmArXtnZ2XKGpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=2BB6F9Za;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDB9606A321
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 17:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DDB9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=2BB6F9Za
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67be1e468a8so2225080d50.0
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 09:01:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796662888; cv=none;
        d=google.com; s=arc-20260327;
        b=eFvWV287vcdQld2LLKgbROTKwiM3cqx87gQ2ZMvYz5zWobvNeX8kf6WGrsYs4XjeAV
         mIJYUQ0aG8jmmM0Za7OA+hZZOMBhpEiFVrCstDKTkQlj0NUvDk87QoLuhe9XDAZ4re1Z
         RjGCeGhSpq1sUdwUg1a/XCqRtttyVpnAlc/HEpK8AZBBzHJ0vFgigRi+gtoGWHbwQ+xv
         8ErWGeaUOj6RN69ddvNKKvspJgjkc+lTwy/uq3J9DwhTlCJl/9YBWnjEq5lyDhkGE40i
         5xFdWxKQmX7Wp2bf66HEmT9njSgR7dEpcfsDDIvL5yKuyGVVt9fGPbe6r/a5OjlM44vP
         qAHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XfBUnZne6K3ajRfVUFU3oPkBAitKUGXugQqWSa8CZW0=;
        fh=3jz4l8XZAIBju6guIywga6XFeK6oD9H13JCGCgei7Fs=;
        b=PeUf7eJei7h5NT57Xt5QSI00mMUiprDac0dFiF0rRpV17K0rquZ9Zj6CVUAMnvcPJv
         oMC3jKZEsMyInCrnBw1wHlJh9zAg/tVcLhnXp8G1raw4WW8OsGmOM8jPZaybSANcHN57
         QI0FfolIUDbJECgfu8ljM2quaBAZuSlzNwDhW6BNBAVS7liG7Tf2MSjJAoVvzRcBHgyw
         FTMfs2Uwx0f2fL3/qn4SyAnLLBMP0ol2GrHFnwgrM2fCYPscbpKeTKXlK0DMpkfjDO/5
         DlmGexwuKt4af/n9+mJM98QgJxlql9TUEgleO0e/L4YDVi6u7mXqgJCxRgLQ2tfQjLYs
         X4mQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796662888; x=1797267688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XfBUnZne6K3ajRfVUFU3oPkBAitKUGXugQqWSa8CZW0=;
        b=2BB6F9ZaRFLI9YO3iLshDOMc1dw5Z7lfCltE9qRiCVEfB7IoBe9YqKiEH/VAf5aqat
         w+GQ6K/PtEJ3bieUMZuQp05Cr7JfRv9ax+JwbWZG79EmfXOUc5uun0s7nEjoNfsxm21S
         WC0Ns+yEFEFo8BgoyyXtAxWWnpKwF2DLyCzCY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662888; x=1797267688;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XfBUnZne6K3ajRfVUFU3oPkBAitKUGXugQqWSa8CZW0=;
        b=1BEFdL3iGmS2yEVpG5mtnnOzLnpSHwfHE++u4fYOJqGSEf2mvKQnCog07YROleVFt/
         DjRH19nSSpLyUlQM3p6Q2I8j7762ABVzv7OI02GSFDj8WG/MynrSRg7zDSoxbTBNrCSz
         X3oXm2m1Z6Ny80bM+MpRaHp1X868X7cODxMZxHWiK+fc7KhsxMOzTq5GLR7ug6af0E8H
         vmhhm5E+GqCpSFNIl6px3gTOrn9zVHi/UKm1MwsyA4J8sJ+WSnsmsFQ2t8fiVPzK7NgV
         3O0mOxGONTXsw2YIzRzVD8J34QPEC0j4Dj3C+tLKsARFeF+EMF69Zeiud+Hbs+Z4g5no
         2iaA==
X-Forwarded-Encrypted: i=1; AL+hErGRnat6cCMrP6OAnMNjYDezPzLmBaZDg1yqb1tG9zAXBfmuaKRVZDAYrypvI819fPSzYycqZR75DHXIeUBiDP+k@vger.kernel.org
X-Gm-Message-State: AB4q+uFUAp5XL2OBIy2MKac7/sODRy5VaxzEnVuJnWOsQxbjIU4F+BZU
	DjoMJT24nMtSReLp8vMX4vPt0LO9NjIjqcflwjXrUqKoHMjjXv1Lh9zmRhW7REUm7fnsMy2OoiR
	aSWvanUzLwRwokLnH14timIFwpzaV2AcjfNEvKzNDTg==
X-Gm-Gg: AZFdTZdDs6T608TwayOHhICFxQ+N3/TNnoexcDN40pltoGgCxSChl++DsDTF1zRrYyo
	/iRhv7wpoUPUN+CxHFgUgbcZaCSWxXJp1gmte4OWQKkWpHVaytZ+663Qedddz7yfrNAhCtx5vHW
	4g4u8nSGuWx6EDHeVDwzHoZD03SUdhb4ugjhDkVT+0db3vihQrsLf70hrpnOQRiVWh6MCaOd5f2
	ljaGXx/IQSTlm00ofzLaLgUTMUOr6MviTfjnmM34KcZ39PA7oNqFX6T6qlGbe3Wya6VcONRLynV
	5MlIZYo2094rItAOcZ/wMIyxYOZ4hDvOqkEeTB7hKPvG00Z+rnnWo53vyEy9OljKfvcma91JrtK
	5/lyeyWBzPQxjXp/8iWpcIelbWTDEkADEzFXXf565341qhGs7Ss4hF98pQS9HZ2TD9nr5XQ==
X-Received: by 2002:a05:690e:128e:b0:677:d419:3a54 with SMTP id
 956f58d0204a3-67f6ec4c6f1mr5528869d50.28.1796662887769; Mon, 07 Dec 2026
 09:01:27 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com> <20261206190053.3584-2-irogers@google.com>
In-Reply-To: <20261206190053.3584-2-irogers@google.com>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Mon, 7 Dec 2026 09:01:11 -0800
X-Gm-Features: Aa3M54okk_nOJPD94HYB_pfhqyOl9agWsHSyy2ySOSAYkJAN4PSMSGLJ8enyDR8
Message-ID: <CA+w=M=Q0k8srO8UV=gdr9Y89ASEU3gbC9AOGoLJfDLKRp7cgoA@mail.gmail.com>
Subject: Re: [PATCH v12 01/12] perf symbol: Use dso__named_symbols() in dso__next_symbol_by_name()
To: Ian Rogers <irogers@google.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ian

On Sun, Dec 6, 2026 at 11:01=E2=80=AFAM Ian Rogers <irogers@google.com> wro=
te:
>
> -       symbols =3D dso__symbols(dso);
> +       symbols =3D dso__named_symbols(dso);
>         if (!symbols__sort_by_name_read_lock(symbols) &&

The code change looks fine, but I don't think any case mentioned in the com=
mit
message can happen today.

The only caller is map__for_each_symbol_by_name(). It first calls
map__find_symbol_by_name_idx(), which calls dso__find_symbol_by_name()
and loads all the lazy names.

Freeing symbols_by_name doesn't unload the names. dso__shrink() only
drops the symbol table when nothing else holds a reference to the DSO.
The loop holds the map, which in turn holds a reference to the DSO.


If you respin, it might be clearer to describe the change as being for
consistency with dso__find_symbol_by_name() and dso__sort_by_name().
Either way:

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
