Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216907;
	b=azYxKWRZPS6bWNs+TkGLNWZ3VQCAoWQxubp2cNkDRcYMfWmL5+Rk1zsf7iFqZJ0KCEAM
	 LpB+d/fomxraU9oJZaN/HO9gj8szch3FR6xOGpc65x3iTGprquvzn+o7tPyOhgS4EszGO
	 dNrp11uxMzRa8Hy2z0PQlFUPzZN8mI7jS30DJ1ceKnlshR/6iOvhkq8V6MMPgY45g3iiu
	 uP6lBzS574fC1s65JEtNwmHOOHsdppANDwck0CmLrAXuUI62+PS0vekfrcDw5zUOtMI3k
	 MKhTnCYzYDZiCg+RhgnozZ8971Cvawy2Dq8S2dy26mGorKUat1ws6/M/f5z38/SShGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UwWo9/5ucD0ny2kWE+cxvYe5shERW7bybOTqqGqs3fY=;
	b=xPR/WRR53lhL47DbnDH1Yg6iv5oey/8o8mPyg87a1/s6HwQpzrmHGeFQHPdFLQ92/JZ4
	 +rScA28lrJ/yXeqbTAl2xbfXbBR0yayMB4K31pCf4Ux8Qc2RH/BV9TiszqyumCG2KziBn
	 E4BWvbgVO0CnBZzzvCMzXjCA2LVEw7BH8G+Ir5jcSklpGLYtuouDEWPQERhj1ZP/H//wg
	 R6PETdp1LxsZCMNYiWtoRi8LNQuUmMaG9WRwqoHgi+18YAiv7hiqxPawLBlwQJD6u9LEt
	 ZJDhVMXD+kkHGgZz2QPx9Vsa1NRAU8Q61O1N6h2t7FXu/5sKo5IyNlHVy7Fp/DfYCmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L61kCyIC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D579606A329
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 02:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D579606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L61kCyIC
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4b190cdc9feso1741631b6e.0
        for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 18:55:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797216906; cv=none;
        d=google.com; s=arc-20260327;
        b=GlV/Mae90rBWNenr9A8FVwFr1EJk4fgHFYjpFFCDakrafDu96hwA7wZ88vzhzFT+wC
         INtn3qg6Ww6RTDRhfcLa/BxOsejMHODnkMdKT37Khwv71ECHxj/2zTvv7/ZJb1046r+S
         X9gde9lMyP2HHoLhhqFt4xGgkJjejPGJMHe3j4pfLqtg4iV7+/o4nGwlOG/K67FBT08R
         t1Zj+V5wzlCy9WvntYAI6J6H9SYCpKvOGCaci57tp9GkkSAnIDtZQsyEt0PfAo18vXzQ
         1a/4O20jcDn36t4FXUMvtc5G5ADc+XajK48iL9zWyBZvqEixJ27KpEe8umxyTGMnk0hb
         UCrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=UwWo9/5ucD0ny2kWE+cxvYe5shERW7bybOTqqGqs3fY=;
        fh=kp/p7sIrF+4DIrPmEfXa8a94FI3W34RmPHGsqfWnvT8=;
        b=czLJCErVOF4NFoTCOJqwdpXDFx+zFT+kWQBk08IS5m09Om5FPN2O++8vbJehOgfhCI
         MZhTeU1++PWdF678khG1c8bqI2UgdVJYAHKj0FU4M9Qheb4OfMYmfBjT9dISdA4UdWHi
         DcRm6SSKzR4LGOYwjuq8BsiTSk1ydYyk2k4mbDecUo7z0pD/PO7yWreqOS7cYCXdZdEL
         3nTakJxPkVflYJrZ97mpZlmkAFfl6LlS7dUTOh8wVRm+Hu7N82/J38n/WZbYkWjNwN5j
         dlFjmUeviV5mhxjp8ZZ4noIybEjxn7HN2wTAMEtho85cDAbCjMB13Loqw+dVhEtw0nNj
         IQdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797216906; x=1797821706; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UwWo9/5ucD0ny2kWE+cxvYe5shERW7bybOTqqGqs3fY=;
        b=L61kCyIC+QGqreBIbnvTsdimfd7DL98vVAY96l9bQPdQtuxuKAxdc9tS832kiu9yiH
         R7gFqwe6UoxQv23KzzNR+q9D7UooFiy8Saw7RiLOu4CwUxqKFINPJPuUWuAeI+jPrbAP
         tHPy057sgA377b3qAuC15+UoLRB4UIgd/LgG9g4hms4EwLMYIPVryZQB7OpWZ01VbLIV
         zCMNc5ZLAhfTyUAHS1FtLyDyfAC+f2THSgLd9e0fFYYds6Kc3TwLygglkSziR75fZH2X
         uEjXnXZoiccHS36Gb2Lj0iBfN9WOYZxdvUKkZOHxp7Vbt4aB+R9Glh6HCOZPsAmn6VN/
         6oEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797216906; x=1797821706;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UwWo9/5ucD0ny2kWE+cxvYe5shERW7bybOTqqGqs3fY=;
        b=1QN6dgbQQct2gMYHAhgPXGViPZoEUj3FzKj6WR8xWZwPke9RydwRO/fQNt3sGFrHiu
         axm9lFDn1AdVKp6lSvyrjPi1BHQstaRawYA3bHVtftQ6x79gmFGNyFgiFyP4mpJhwdfo
         D7OTseuNNDdalhjozpEJgBtFW2b+KZD+coUZfsxBnHrGmYq7RrdSlSaRJwT5e/Zy0Bm5
         6tuqN2PUbzhfkK01JNGOVOyHJR56sjMpBv34JaIfl/ti8XItmuSA4NyDjmVmino6oZbV
         JS6/8RxwA23PtGebkZ2uEDOWduptc3sAGsPKCVSRF100OTfJwO3lrNe2RmhEoA08nzzn
         zoLA==
X-Forwarded-Encrypted: i=1; AL+hErFIJochee6sfwv4E8JYDncBhvgGVuT2LkIJvXk6rsz3KK/qCvH1ksqi45sNe9Mu1m4tbNIIa0xB2gLJroZAXGOP@vger.kernel.org
X-Gm-Message-State: APuU4Z/oZljzfP0PuRo9GrOxJsl9hcE/9Pdu3vruZ/U20LH+FpQCrI/I
	N6HWCx9p8ouDoHbheRWwau+7nRty1xzlfp+zmPGuRd1iiRhyjL/xkpGBQ+SlRCsk9CpOdhnHl+/
	aGCDg/YhmODX9qbr/H13SaGaAG1LMBjgCKy92zsE+
X-Gm-Gg: AZFdTZdu3KnNTJSPBUNgxcucofTOmEQzwaNxnf566rNxoV8p4aAqwHI4C3oSIxq/4Ku
	agE26Iqe+HwKzvNQiCp2ys7FZD16wFWV9Pft9Y3QXE0dkvrLvs+g8qG6F6itQ1/FehVCkxJ6Cdc
	AiQ4D6iCkXN+hw/qm7/+DM8XGDdHsNixjm3ui5RSzw9snK8QWgtoDHvOtLSv9SveSKZCLt1DWDJ
	4B9GOzacT0KzIb0QAQn+TQ2eImh+Rm8dYM0rqYWDsW8jEeuutR250CCLEzUnp6qdDxcFCmTWhEu
	0ek4RTI5RopTP6A6n3ipvNW3gFw5PfVrwQgUxdaNq0CrXSbw74D2inRWrlsEbIHipyzgqH6gcP5
	ry1gD50gqy/gfkbe+Zt6bhdOiZ1B4kGRHeKQQGS+Yqp0xYyl2h+9Z8ocGDK0J5yB4agThUc59Ji
	pfkjPRXlup0Q==
X-Received: by 2002:a05:6808:6612:b0:571:c073:748a with SMTP id
 5614622812f47-57fe97ce4c6mr6958209b6e.4.1797216905692; Sun, 13 Dec 2026
 18:55:05 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 21:55:05 -0500
In-Reply-To: <20261211170344.192f0297@pumpkin>
References: <20261211035632.2181390-1-tsehanlin@google.com>
 <20261211035632.2181390-2-tsehanlin@google.com> <20261211170344.192f0297@pumpkin>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hans Lin <tsehanlin@google.com>
Date: Sun, 13 Dec 2026 21:55:05 -0500
X-Gm-Features: Aa3M54qiNqyBEt-30C-xU8mFcfrcoL2DJk7A0N1kOhSdJvK55DU-MHBmFJ8fY3w
Message-ID: <CACwAPhOpE=xRA_jQqyECDgRmvh1gPLJJRA18+szq8DA4MsKL_A@mail.gmail.com>
Subject: Re: [PATCH 1/3] perf/core: Clamp wakeup watermark as unsigned long
To: David Laight <david.laight.linux@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 17:03:44 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> >  	if (watermark)
> > -		rb->watermark = min(max_size, watermark);
> > +		rb->watermark = min3(max_size, watermark,
> > +				     (unsigned long)LONG_MAX);
>
> I don't think you need the cast.

Good catch, thanks. Indeed, min3() already handles the non-negative
signed constant, so the cast is unnecessary.

In v2 I will also tighten the upper bound to LONG_MAX / 2 (so strict
signed '>' checks never break even on a 32-bit 2 GiB ring buffer):

  if (watermark)
          rb->watermark = min3(max_size, watermark, LONG_MAX / 2);

I'll wait a day or two for any further feedback before sending v2.

Thanks,
Hans
