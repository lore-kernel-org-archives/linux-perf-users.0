Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765802;
	b=x7LKH6cNbE+btziHl/RTjpPb1FWOie5kawCixihV233VtiS/IsOkg5CThuJd82UbUZnl
	 LrQgZdpLB4PMzIhd7PQm+Wt1+tmawerv5PJO82otTUeyLEx8htR+rEy6mbr6VgrZ7GYyX
	 jAJHO1ubRoAPSC4U/NJErLXmJQIcQP7Vv1S9Tu7OUILr520VQpoRURMc+mfFhgj4TMabK
	 wxdaXF5nSVzXG35Wr3jikW+cr+VeonWHJsvU5p5RwJjX0IsW3aqbCHgqzV547Z9xtBo8h
	 jBaczcHY6BSk5sXi+ELHk+BLuU4sZTHplFHPBqYXV6AWjxp1joxKd49ejctSiSTOZ+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=DrIHBQ8yr6KwUvrB4IYeEO3erWA5I46/7Xu4YZDS4Bk=;
	b=hrw2QLTL98QtPDbCmBZSQAlbgMzQsHYrLVOfUlxsBY+jNIG3Mp4XQgghgq8w2ininf+y
	 8wQCIRQOAHFfsOFQL9sf9q7E26EZp9Ht1GPasCo2/ekPkZv1uSbmvdnPS/6Ia2yWSBmFp
	 bvrXOrgH8On2TzAbSKU2Nz37EXpSknxQ6jka/+TwVSR+lM6GWScxy3kGGKU7VkJiy89RB
	 WS4jln+6K3IksKHiA9bxWSZKBCMXvHgLp/RXBi3GiJo06MZOfPJmkN/2xrfAPfGbzuuZR
	 PjXwcq34ZolSAsUta/NeSCdOGOfHxAK9659XZgEw7NGIdqCNaDyTh3pkBVawa+K3FTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FG5xverR;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5597C606A338
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 21:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5597C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FG5xverR
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-387568f8f14so282902eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 13:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796765801; x=1797370601; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DrIHBQ8yr6KwUvrB4IYeEO3erWA5I46/7Xu4YZDS4Bk=;
        b=FG5xverRP7X0jFap3eIYbhn9owdJRBpARnWonS7li3aoBCoeRaGg1ChmmuYQtNKlr2
         LwI9tvdxU98uN9yBIp26f4kEOhMXU7FNjBgOMq5KVRynczeVMqoWJKUdPkCvB0Z2COrX
         b/97/6wH89cX61VeHuogox3LNdr0KFjwy0P6LwkvAQvXzYVK4jVrfTpO7lCmxXVw4eqA
         +U1jpOYkl59HKX7RkXodkK2766efZWzX9tsC9UWBmzPi6mzva7eQ2HfJR4YT5p12rbnm
         +4chqMIqQi7WgZBKmHdOAm0qPFVOI5BKoM5R91pmD8PTO0hdqxY/0Axq3EO0I8Vfrb3k
         OLGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765801; x=1797370601;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrIHBQ8yr6KwUvrB4IYeEO3erWA5I46/7Xu4YZDS4Bk=;
        b=tPDmUgFwHP1NmOE7kwayw058xDuhtZvcIL/iT6QFz5x5O17ynBxjzI8LmQXjsu//3M
         z0XE/92SYPBQZMBExfYn6JPNDZwqwzXAPN1+PeuFHU0hCQIBrgkxge3F4lPT7bX1kcUI
         RrkdPN+0P9ZzXD2ZnyzPh9rliyWO/HAQzPjodJ/Mhi5NbrP0cEjyBv4yEYZ5ScZibTwY
         y0OfoED2AYGu1whfx+LOA7vGUvYlrPeyifVf/N8wA2bfuvTR5e6RYAYQ86FfpcIUSibo
         ooVhpE4ZlPIlRHzIdIj/XxTDc25X/dhTG0Bb353sQZfgPzttXFd5WeptZ3PQHE1VWjNK
         RU+Q==
X-Forwarded-Encrypted: i=1; AL+hErFbvh553gSpkVTw2Jmqng501hQ1JKjHKWp42UuoGPnesuou8bvrdH7/5ZHEfPC3RD3lZwci4gK0hvm79yQ/1d/N@vger.kernel.org
X-Gm-Message-State: AB4q+uH3B2vjppBJ+HO48Iq1R0lfmN7tTzBFGyJs7Hwc3Q+YhUYajb/E
	mXQEFBwdFs9F5fG64i6c9P/9/AYtBdhnL2mEKYZhwfhWC/XCPr5wSNoQO7qWPZI1LLYtdOcjTZa
	dmSQbFnj5xQ==
X-Received: from dybuz23.prod.google.com ([2002:a05:7301:5097:b0:351:4a2a:1ece])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:e910:b0:386:b99:8ff9
 with SMTP id 5a478bee46e88-389bc40a53fmr621574eec.40.1796765801114; Tue, 08
 Dec 2026 13:36:41 -0800 (PST)
Date: Tue,  8 Dec 2026 13:36:28 -0800
In-Reply-To: <CA+w=M=ROmGZGp=xphJx-sb2zbEQdBsjL2au_LgGXDJAPj9ck2g@mail.gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com> <20261206190053.3584-4-irogers@google.com>
 <CA+w=M=ROmGZGp=xphJx-sb2zbEQdBsjL2au_LgGXDJAPj9ck2g@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208213629.2271047-3-irogers@google.com>
Subject: Re: [PATCH v12 03/12] perf test lazy_load_symbols: Normalize vDSO
 temp path in report diff
From: Ian Rogers <irogers@google.com>
To: Alireza Haghdoost <haghdoost@uber.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 7, 2026 at 9:15 AM Alireza Haghdoost <haghdoost@uber.com> wrote:
>
> Thanks for catching this. I could reproduce it without the patch: in 1
> of 20 recordings of perf test -w thloop, a single sample landed in
> __vdso_time and the eager and lazy reports differed only in the
> /tmp/perf-vdso.so-XXXXXX name.
>
> One small thing if you respin: I think the function here is
> machine__findnew_vdso(), not vdso__find_or_create_dso().
>
> Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>

Thanks for reproducing it and catching the function name! I've updated the
commit message to reference machine__findnew_vdso() (via get_file() and
__machine__addnew_vdso()) and picked up your Reviewed-by for v13.

Thanks,
Ian
