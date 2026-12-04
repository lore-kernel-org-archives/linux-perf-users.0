Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796405796;
	b=lAQ+cH570VHv+ZkNp46BdxQNXwz8YbzdRBTIYPTrT+hs2IBgyzsHNFltOxay3Z7GxNbE
	 scu5sNwMHvrfcHTn2MiSglk4WiXmX8fUU40/sURNPHrpI0J1E3Y59iVRcX1WckdrU2l43
	 4eXZHpOC4vo36jnpxccUzFBKJ7ruJ1QXyI6yTi0P1wssZcY21244Hcn5vqMbIpw3I6Ykn
	 LJmAWacrnfmuByOWCSgxhGobUU1VhLDlEzB4ztAVTuhoE2Hg8lJrmQ9zziPSbuw+TsbSZ
	 nGsvYaBwKTgdrIAfSdpeggD5FrS6x2qbLsGPSJ3boXUWjjQlDuxp+h2cNEO/pK32mcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fBNrOXtOIMjlFzUn7z1Ir2hW1uOlGxL1To7DD03JPuE=;
	b=ntWSKA5BQ+DUiEYgYDWODZMF84UMR00bq3gdAk97NY0FnkJKtXx/7FtqwEDQXjZx0ggY
	 CQK8z83eMVcfD5lCPK/C+uHKO2MMDIU4QV2za+CMKtU5i89MaEcwIv96MJi3CM7DJj+e1
	 gmLMRAPQjR8tvvTr/v+Bw9XoWD2K1EK7V+XgSCzqjVt5pAprJqODJoPHiXK8+YA5bQ4WV
	 dMi397CwCx6+5mPcjC5r6Ut5VOno/lteMdX5O+bmEAbTAvue4BJG1q81WX2eVPHme9LmW
	 a+b3xpnedyMUVpeICa5MfJp8+7AlgiBwBKs8qQyek+/Ank3eFqRzkVeoqj6lUa7soAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DCLwC5OD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6779606A32D
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 17:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6779606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DCLwC5OD
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55be673e029so319621cf.1
        for <linux-perf-users@vger.kernel.org>; Fri, 04 Dec 2026 09:36:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796405795; cv=none;
        d=google.com; s=arc-20260327;
        b=S/VbosWTVHieMlM4EF71NXFzVzs9xfksv8fnYogmd7pCceRrKXTS/8WBIi6bxxoWwk
         LbOBasUj/dj5EI4UZAwWks34aQ1yDayBasvzBzTvOgmiToIyhmXw4Lhfe67cvYL5eXNH
         iIOv/gWIF8fDolNcjSnbe1n4LafdLZXmi1REyl4kSWgbsHt3IrPpdvXwVsfqOnjjkY7O
         TTodu4WTx2j7ec8d9E7gaWEtLMHYcs7teBv7meuyfL3Yw2liNVsl8rAXdkBT0OWlktYC
         Btexu1V3qFaKrZi6caVh4UYDYBb6IjeUn6rM8YNxQkY/PnhXWnah9Ncuio9JoUJk9+rL
         nOaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fBNrOXtOIMjlFzUn7z1Ir2hW1uOlGxL1To7DD03JPuE=;
        fh=oAVAG32P6QLjWrnJRliDT2/ypoN+Z0di+78tazaFm/o=;
        b=Q856Z46ixDfEOX/1nHwyF3UKRL+MEx6RC5+5p5sao33uJQLPlZ9NKl/KU43Q02J9y1
         gq/GWp5rTLVPfWE9eqtdC9axW1Ej4Lns6VSXJoGXIngkIusL4OANUoXRA7SJ5xa02iN+
         +bjnbhm73MBhIHoQ64M1ypGgSb7obB7Ve+0MvlKihYexAoEw/9NInjrc0BXdmipcXOE3
         axsHSl6M3/C5rh2MofpjNJseAp3+fnBkJgruSeUHf62L709wcOnftQJ4oVQIrvaxg4V8
         Diikj4bEPO07wLRmZubdGGLsqXK4vsbDjVUW61xCffH+5Y7EDyrw3yQtanl+SV8atQ0n
         GvBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796405795; x=1797010595; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fBNrOXtOIMjlFzUn7z1Ir2hW1uOlGxL1To7DD03JPuE=;
        b=DCLwC5ODOWLowyYZJMIRZhBxy4W3ihKh1YL4bkDb4/cuXGIJZAzWyrYK2mWxDbXCVt
         s/vJT7Wsle5VoaMdlYUz38gUHlUt89QKBOavgrG19nuDJGoRM+hygH7ztfEmswla3t7M
         tco8oqQKItSpRkPym2bd7hgin/bybypnaX+nnYLES2YcbGqxVPhLlurGKh/z0LvUSse6
         K0cQS7U+WXyxNzUHKNRnrfWHavwPBEfIiGkFcivYqg3/o5YML2wr+6UmQdaY3zA2XjCN
         0p5rKnA6jVJ0yNcF29cWJ6NiMsjoYPvUGCoLt3/K+CnWH6roVo7jf4dGbQR9eAUmcxX6
         jTzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405795; x=1797010595;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fBNrOXtOIMjlFzUn7z1Ir2hW1uOlGxL1To7DD03JPuE=;
        b=y09Knt5gFeUys3mVfyMUTE2VsTWnwUy+gFd3bU6PAOkB1LTmQkmqhobT7e80RG/OrT
         Yw2ZHBHN0lUrjl70QShwmW6OJnXfn0adLQQeKO2hYzUJaZF8WUwyTEjtYjZsMu985Asv
         1l1YvLWhuKlAOtAN+8ax7TyjMcBP03KB1zLl9QGA9nW00PhQmjIAXxd5GR4L+cVGMCUN
         6oiHvhIrOx/GynMJP8ABnqyRe43RJYl0twVGCJf6AHusUkUnbOzxmI51G49y1OFQ40lQ
         aIIdFmTYlyusp03Nvfp/bEDxBnhRdczmlGNsR0KFEuIvW+B3KVV1Y7Rp9nBpTmMydygs
         tvXg==
X-Forwarded-Encrypted: i=1; AL+hErEZxd306aMImPCx9qWZa0YK5BV0XH+4UlWrxWACDg81UllCyW6Q6gi70tvCGBRRQn2BZ2zvVFz3aY1suPpZwtPk@vger.kernel.org
X-Gm-Message-State: APuU4Z9O7W1cXGoDWvExbCwU08rCOqEITCbmOC57mu0YSNj/wx9pEb+i
	o9yCaPwcJidfaIwMreb576o0QP9rEd9TohNaPTLBbGWm01+RE/FblVyqQteSeLQLKXpGaz30B3n
	4lW2a5VJGVb6DaiFT5iJhruVXOgiol1ljA0gjmvXA
X-Gm-Gg: AZFdTZfDAToQ6MNTkr9erGDfy2SuotweJ2eI/33NRjLHoUZBA3gG7j7qMa+r4Mz04HU
	HnRHI+wP7hA0Mddy/RrjyxHxGhOrIHkYS03d+pdJUY8dkY56F0jP+weebMuybvNaVhC3213EIXP
	wS7dVk/pflAyjEI+/6u1xbF9Jf+0t04rOSsXiHBgzh/+y8c/DAi3PFBR7z5FVrU6Ud2cslMZBiv
	zU+9CP8jaXC5Xy9oiaJX0jydmEw/XeFBTg+njhil0zp2PmmWtfp+GFqZMdY3/FAGKxSAK/EXdkh
	liFH29XL+9gesy9S/yMShm3uXXPcj1mu8UI4jGmNRj7D9HvAIUXiKQZu84y1YrfbXxD1poyxy1k
	i/h3mIXaafmIaO82i73yasxLMkPlRY93Ma5tpP931oFVIZiluYNJOJqH3KOuG9LpnNgc=
X-Received: by 2002:a05:622a:2443:b0:536:97c0:dcd0 with SMTP id
 d75a77b69052e-55e46e6a1e7mr491891cf.4.1796405794105; Fri, 04 Dec 2026
 09:36:34 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204164752.853673-1-sashal@kernel.org>
In-Reply-To: <20261204164752.853673-1-sashal@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Fri, 4 Dec 2026 09:36:22 -0800
X-Gm-Features: Aa3M54rrQVKTVMTayYwAIDEfvh9FDD0w6f6aqGSQC6M43fmlcB3rXdnmtKPe03g
Message-ID: <CAP-5=fWPzxJmROvtadG-hGkHy3pc6gSBGit6nzQRwgfi5HQGjQ@mail.gmail.com>
Subject: Re: [PATCH] perf build: Do not use the mypy cache
To: Sasha Levin <sashal@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:47=E2=80=AFAM Sasha Levin <sashal@kernel.org> wrot=
e:
>
> The build runs one mypy process per Python file, in parallel, and since
> commit b3e9c396d0ac ("perf build: Make mypy build test opt-out
> (NO_MYPY=3D1)") it does so whenever mypy is installed. All of them use
> the default cache, .mypy_cache in tools/perf of the source tree.
>
> Since mypy 1.20 that cache is an SQLite database by default. mypy 2.4.1
> sets the journal mode of the database every time it opens it, and that
> fails if another process has the database locked at that moment:
>
>   sqlite3.OperationalError: database is locked
>
> mypy reports this as an internal error and the build fails:
>
>   error: INTERNAL ERROR -- Please try using mypy master on GitHub:
>   [...]
>   make[3]: *** [util/Build:426:
>     /tmp/kci/kernel_build/util/setup.py.mypy_log] Error 1
>
> Which files fail changes from build to build. KernelCI's arm64 perf
> build of mainline, with mypy 2.4.1, has failed this way in 17 of 22
> builds since November 26.
>
> Pass --cache-dir=3D/dev/null so that mypy uses no cache. The build also n=
o
> longer writes .mypy_cache into the source tree.
>
> mypy does not start worker processes without a cache and exits with
> "Cache must be enabled in parallel mode" when MYPY_NUM_WORKERS or
> num_workers in a mypy configuration file asks for them, so set
> MYPY_NUM_WORKERS=3D0 for these runs. Each run checks a single file, so
> workers would not help.
>
> Fixes: b3e9c396d0ac ("perf build: Make mypy build test opt-out (NO_MYPY=
=3D1)")
> Reported-by: kernelci.org bot <bot@kernelci.org>
> Closes: https://lore.kernel.org/all/179589234320.273234.15340882774679334=
017@kernelci.org/
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Ian Rogers <irogers@google.com>

Thanks,
Ian

> ---
>
>  tools/perf/Makefile.perf | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
> index 4cc5bb3011da4..142237fc626f4 100644
> --- a/tools/perf/Makefile.perf
> +++ b/tools/perf/Makefile.perf
> @@ -269,6 +269,11 @@ endif
>  # (substituting escaped spaces so multi-word overrides like MYPY=3D"mypy=
 --strict"
>  # are removed as a single token) so child Makefile.build sub-makes inher=
it the
>  # MYPYPATH-wrapped export MYPY environment variable.
> +# One mypy process runs per file and they run in parallel. mypy's cache =
cannot
> +# be shared by concurrent runs (opening its SQLite database fails with
> +# "database is locked"), so turn it off. mypy does not start worker proc=
esses
> +# without a cache, so set MYPY_NUM_WORKERS=3D0, which also overrides num=
_workers
> +# in a mypy configuration file.
>  ifneq ($(force_fixdep),1)
>    MAKEOVERRIDES :=3D $(subst __SPACE__,\ ,$(filter-out MYPY=3D%,$(subst =
\ ,__SPACE__,$(MAKEOVERRIDES))))
>    ifeq ($(NO_MYPY),1)
> @@ -278,7 +283,8 @@ ifneq ($(force_fixdep),1)
>    endif
>
>    ifneq ($(MYPY),)
> -    override MYPY :=3D MYPYPATH=3D$(srctree)/tools/perf/python $(MYPY) -=
-ignore-missing-imports
> +    override MYPY :=3D MYPYPATH=3D$(srctree)/tools/perf/python MYPY_NUM_=
WORKERS=3D0 $(MYPY) \
> +      --ignore-missing-imports --cache-dir=3D/dev/null
>    endif
>  endif
>
>
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
> --
> 2.53.0
>
