Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796663764;
	b=iO/xm0WWoFm8dp60fWUafsYIQm0AnBu831qci7ovnp0c3feIHvKrzJHFGdA63W1JYSm7
	 K4ai0dbou+S7KqXinsrC8+qDeYf+1wB4kOJQl/gRI73v/PMTIOhUrINvF5RRrLMi1OVqH
	 NOwzMFtAlVyvormMwZZ7EL8SI07cDiOv3cRlqXoLM4u0ob50g4xdQ76efKXGRa0bdpHs+
	 LnU9+Hc8FWNw2dbXJEcVMNIw2ZF37nHnoJQxHzcUcklepck/G0Jc8Ip0SI0ROvmjoDh52
	 YsmF8LbUNqpWTueFU9zDCRSYuaCKczcEF3I0joHiM3y/CU2ErUCpVifZ/y4kkJNA1Qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8j1u6S9NiGSvFxINsUisgOZoCiQbkNHrNrd/GWweZ0Y=;
	b=Q3lGA7qh1NjYAxkISYzGyDin48pHHzwASEyYOW7ClWFJd4NrctMFwH/Y4aByrBg77HqV
	 F9ZfREng6yesxu+PVCMM7Hf3g3iybB4kSbmpIxWUTU/xKK4RSzT2dSveVLyUe5OVZkjFN
	 dkbr5JE1HYTDWF2NDAqtQkyfmDAGOUfXwGu1BVhKMMFDR7qlx2yunpdY3SVNHWSgoDjRL
	 heDZeQ4lFP2yno8rdbDAG38ByRzWgPCmCC0e+cqWnYv5rL5TkEVNxaooeot9KfcD4qgp6
	 +1W9O4O1oG2kxYC3RDuwVr4pieGYxtT0Vga+m8pNU+MfpEJUD4vYOmIlJdwe6V0jyXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=y6MWf7aq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA704606A31F
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 17:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA704606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=y6MWf7aq
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67c0bd676eeso2435110d50.3
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 09:16:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796663763; cv=none;
        d=google.com; s=arc-20260327;
        b=H7pwW+F/pOvhS6QJHAFr+5kK7mdrzj1b1v4izV6xqHstKkvZaLny8cd6zfLd1RGTEE
         vdQtRIa6Ky2kBl5AiL62QPhSI78UMlu04qxlOMqH/rI9d1yc5fCCtsZQrtKlsHOhXgTz
         CZM7oCMPHVZ6B/JaZHVN21BOcIzsmRVIvD0tV3751TWq/Ox54DmKb9myjl/TbqoMVQmM
         LAapHzJQlTv0ytlWtrv264ATNHcyMppqqJ+agQfIS36x7n7QK2btmftm2um+6qbOW2DL
         VMGzdxohosh/PAh8x2HNLOAQZo6J/5w2Ysknw5pzYUxu0i+73IXuRL2+hphMUD6ztm3K
         lC6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8j1u6S9NiGSvFxINsUisgOZoCiQbkNHrNrd/GWweZ0Y=;
        fh=O268VmJ7F6xO44pdqvcqerbySx3dEwPWez3PRtX0EAk=;
        b=YfB+1IEkGCACvAdphxGxDMujFPyaFDoUeuYW1tiOOoRhlB8JQjrEQLAwR2RmtWY8SX
         bsFTu77RFqT73pmd037a3pc6F8yHvYw6gfxYJMVRznSbORJWM+4WgjT9GO4WccE3Kh+2
         urSA6LEggvWvg+7jc466Rre4/RKDTuS49tT9cID5JwLwOfIfEK8dIzWn//+GiV4/tjR3
         T018ESI+1/ViuzDceBZTP52KGxZq0iPgLU//bsh2ypT0xqIUYYBpNwWCAVZTcT39FTr/
         eL5yp6QW0aE6S2HHfobixG6PVwjD6qUTKKATHmrmmx43IhLEaidufHgr3E2l/oxXoOaW
         8PGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796663763; x=1797268563; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8j1u6S9NiGSvFxINsUisgOZoCiQbkNHrNrd/GWweZ0Y=;
        b=y6MWf7aq02wlQMDDTmYNqJVSFrTPhWCmOmFHW5vGY0zY72TaCvCvCU6QVl0XfEYZX0
         aO1KbNKgi/3tyjVkbxt5dnStubv0sJmsGOyP/hIRAH3U6svyfG2FBE3rL9bJP9SxmxoF
         QwjbRDWdBEYoOz9loMRBugaQGZx5SGCp2RsAE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663763; x=1797268563;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8j1u6S9NiGSvFxINsUisgOZoCiQbkNHrNrd/GWweZ0Y=;
        b=jON0uDDycuR7lDUvfyyjOFc9wf+yf+0gfNjBkTSTI5TjlervPEJKudZvu0OBMqQhaB
         KQ7bZ52AhNoyhn39qXeGsEU0sI9wA2dBcWP3P6EbotxirJq4ytlsckrBMemCAQLb2yDR
         QK8O2bHdDm9+pox10dqjNgETR+7Bl70r/oppCjWe0i5lUxxX9G0g7nOPGkJIYUzDU11b
         3O65jGAzxAfjIPED7AUqbqMVhA5MIWDvRlA7Wed8qRYS6qYQbT5bl78//okxavzIqO/2
         uhCldwssFaYm7wxZzaT6CinBAEANWYUx0jg3uv1p2SUAEh+pV9baShjJBYWExnsNHiL9
         1fzg==
X-Forwarded-Encrypted: i=1; AL+hErF/jtOIAKx3M5F0TzraU2y9Qt5CsD+OhEcZkLgIoTcrJdcXD+BZZwtOMrb0ufe5JobimusYHMAmPYCOP6fZKr4J@vger.kernel.org
X-Gm-Message-State: AB4q+uEBImXgdwW2QvxEpCdLwaSK/LGlcSTKcGn1+p0Vw7I8G7gIY+T1
	49NTO92XQT7qEEWkhjhcu/dTMfCtYwVk3eNW+0CVQiNxJTGElA33FRmiA4Jwek8Rd7i70Sgi21I
	Wtzp5cLdD/XrT3np+kv2l6+RJkZBdLNFRqtzp2LEZ52mDaP/prsL4V5ACTg==
X-Gm-Gg: AZFdTZe4kExFivx23XLg14zk4Q9asRt3MaI51hnMBFfXpQzPt52ZpzP9jx4+FkjBUUZ
	25/dc7axFZsb9abTn+OK3y3UzgzLgRKk6qYLG5C1MbGQ6jTOgdh11Tg6/T3vXN7UkYUcvDN3zLU
	WCyxBQourAja+N3jvert80bXvQGpkKcsjtz7CbOD/CUWnTxtPfob6ybFkHlpzFDIvL70EXzeyGb
	JiIRFN1ROlnyljOdPniPOKyLc42jTzpmIpeLuOPw1yGy/PSfMpP7dm6ZVk8ajGu0emvJJeZV8IE
	niOF2BUPP3V1Y7oqimsuU1XeeAAtv/foqdlD/VXK2Vl8nTTNenJe4m+MgNGglzLQq4pDQBnTOMB
	vfDxZDUcUZocPiYqrMOY9Z0FQ/7yIHUqLsZWzeeyLwDNtMrVgNp/e5BOFOA2etn7GBW7aDg==
X-Received: by 2002:a05:690e:4399:b0:679:93e2:2002 with SMTP id
 956f58d0204a3-67f724505f3mr3157128d50.80.1796663762637; Mon, 07 Dec 2026
 09:16:02 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com> <20261206190053.3584-4-irogers@google.com>
In-Reply-To: <20261206190053.3584-4-irogers@google.com>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Mon, 7 Dec 2026 09:15:46 -0800
X-Gm-Features: Aa3M54pWUCKkcqRSlFtvyhxf39LGhP77bJ1xOBersjdo022mNkQH7uEpQlc0MbA
Message-ID: <CA+w=M=ROmGZGp=xphJx-sb2zbEQdBsjL2au_LgGXDJAPj9ck2g@mail.gmail.com>
Subject: Re: [PATCH v12 03/12] perf test lazy_load_symbols: Normalize vDSO
 temp path in report diff
To: Ian Rogers <irogers@google.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 6, 2026 at 11:00 AM Ian Rogers wrote:
> When a sample or
> --children callchain frame hits [vdso], vdso__find_or_create_dso() sets
> dso__long_name(dso) to a per-invocation mkstemp() path
> (/tmp/perf-vdso.so-XXXXXX), causing consecutive perf report -vv runs to
> differ even when both use the eager loader.

Thanks for catching this. I could reproduce it without the patch: in 1
of 20 recordings of perf test -w thloop, a single sample landed in
__vdso_time and the eager and lazy reports differed only in the
/tmp/perf-vdso.so-XXXXXX name.

One small thing if you respin: I think the function here is
machine__findnew_vdso(), not vdso__find_or_create_dso().

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
