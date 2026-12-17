Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797479089;
	b=jmPj731CynF5T882OFgk/yOZhuh7+vgjfmIDJlOpFfjdKqyLK8asf3srneXChf1mOeR3
	 217V44S28vZrKs03v8eCpmPaMGun4/P8Hxz+tSV+Idv7fr98l68EMj4rNZVfXojlMFHp3
	 nyRcYUGttCi1oTa2LN6C4/etpZD+jo5V0SGQuv8tp1NxkWGp6YG9xFqmB5zRxDqEhTd8z
	 t/A1k3hL2iBi3RlC22jQugURU4BB68y2YNA8wS0N4feuj+eQwfZIvlJJLJe+Q5TOCg94+
	 kOgIvIxhT9XAjoCAMxxZhAfLl91cCQpflsCTbkY53hNT4dfSn1CfOm5YGlCeaDlkyIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XnHyVgILJIcU7zMjPsoGsjy4m2O/D64ajrY+yyIWl10=;
	b=O+Njq1P96Exo+ZGCg8Gi6KLpWXaCEfa68bpCMZVs9sD7ZG7tgGyTMplPkAQuwFeXsw4P
	 5SgxeuFoQhcJOFW5HxrQ2Y38aOTO7Pz1+ge4QOOxp2rVhhjoro0ZHiuXEL3PYT4dcLN1k
	 f5ebQbpJTypuviGymebL0DBcqd2tbPUccvyn+wuX4VOeLnSUSGHbffdgVk1KJV2vi/qTY
	 uaFPtYdXxtEDmNFtf1mYWYtos3Hnl6xpoIXhsziNkV9MyWYjB38o2lm3wIVNSF9sMJ3CA
	 +w8CFt04OKQkjNCwdwzNIlxJQF3d3PrHpcBF2xjlBJhHW4Ok7v68/pXq0oxE/w2lpZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RIi1M4Y+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2681A606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 03:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2681A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RIi1M4Y+
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-54492d8a988so183871cf.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 19:44:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797479088; cv=none;
        d=google.com; s=arc-20260327;
        b=D/M40IAMpZvnEf37XoSRXeVB8mn1UWoBZnsUVI5B7XEw+1QEzENBRH6KTLN84ywraw
         Q3rDbB7y5qev9XPC/gqb2oNcnBy3m6K3DyEs3If0wVG0NlqO2mUd+RZkaXjzwVUYN8Ml
         dbh8S5V77+omtUcTxhnVoqsbOsIj3Jry073mgC+v6fMZsItS7XnUGMz1bX19FbIj1Ujs
         4AixIF3SdPqR0lkR5ktjtFi86tAryvuuNqln7EmRL36JAIcTotsga4kVQfjeRe4ObAod
         trgu3BOQG7AcQ0z5DA6R3qt612HuodEeNn/cGdzZiplDoyJF2YWydan9CpK4BkzvKJM0
         PJJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XnHyVgILJIcU7zMjPsoGsjy4m2O/D64ajrY+yyIWl10=;
        fh=AHATlU9IsMI6ZTyCJm3mCynnZm4g1m42sW1SbsykoxE=;
        b=jtc86E4Rvf6W0LHA8jlsb4f9eNFsr8I5JJwZ9o/N+S+P0p750Z2rPhCleNsB0dEXYT
         /jBYdU99KdBDm6QqdD2ZNCA1LEJOF36CIxZLUFX3JMS0CKAYj9d9Ly8phg4OVy79urAN
         rVSdtMz6y4LXp6tAY8kxsUrS9td3efuAuayzNIGjDWWetjl40p+WxFdH46Usa2huCt8s
         2CI631K/Z7jXwR3+nyfT2Lbp3b3ie/rXWZlbtu5NQfOUtJyylrTLmSR5kQM+W/kyNGtR
         4++ozl6EFiO/0JusEYxaBGxdTjdlQ1XWj/+vj8jcCP2IRtEtULSOAwUVpoX8S1INPoma
         imDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797479088; x=1798083888; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XnHyVgILJIcU7zMjPsoGsjy4m2O/D64ajrY+yyIWl10=;
        b=RIi1M4Y+IN3VWh1gyUpKYFRtWSLRhZeExpIYHCtc/+BcJ65hX6WJDgEL/u/lKG3pyJ
         O2ECoVuqvVQl6TQHXyuZArax5tcxUdWObX1MbV+GR5tvwYapGAOe/On8JPQ9WbdPhiVs
         XtbFrX75qAdwFQm9BfpllTGDPji2Bw1Km0H2IvCJrg8n/DASrLQwsyA6+SgV5YjMai1W
         Kw/aGGAOrOnhuQd+N7yJg4MFEbbmNH5w9HFq93loza7OxlPdvZWRWQZQKaybGOHOOZnI
         qIVsT820WS0oSMer/4vkDVXXVdhxZhvl7itWDWZTEC0YedqhLHH7R7945r8SARAUS8D9
         h9wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479088; x=1798083888;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XnHyVgILJIcU7zMjPsoGsjy4m2O/D64ajrY+yyIWl10=;
        b=U7LmROO0HazU6WPEgJPO+tfeII0LFmqdPDMfaYAic/TQLaXPnnsFxP8leq98N/6uSk
         aHl/GNzxgRuqyyJYfh1J1EZRXMplrjr+QX7Y2rqwYvYIkWnk9GAazbiI6Wh2lksX0j4d
         tY7EghKRasRk1jIxxhMgrGUTDCAW+jZEf3CNETBpti41iAvw+1YgcpfdBnDUwoOLQA9j
         8WdTjGGNkzxy2jYJ/LaLZWY9PitdNJ1JvthVDPI5iR5cmVo7tFMonJZ82iNuwNKPOefH
         PAFy2sF7FgKE1NKlTjgt9x5YdmkgvSYLzsUhhC4MSL7BvYF/MB3lJcTE0U8rPdPzHy4C
         u4KQ==
X-Forwarded-Encrypted: i=1; AL+hErHtAbErXLDSnRudQ9hCIoCjDmYsjHa6eRk3/COqoCaHnctg60eZOsxzVVGeicRsJOrnAn1md44nUqsuU4DesrRb@vger.kernel.org
X-Gm-Message-State: AB4q+uE2Kg0wq9CZ3q98uXBfulUSGrUyKL4rQqfvRobH0ILT3TmWahH8
	wtM/Q9XoSCfuqP/tBET4nNC0ZcZqnUhQht5GauGgQN+oIQycVjfaz5Ydr7ugpM/Bkz8w277Ghsj
	+lUYYPrYdgmtE0i0ps26DwLiWSxCM/lhxN696rTJQ
X-Gm-Gg: AZFdTZc+ts4T0tfeyRN4aLH3PlbFV3O82SdFN3Jf6k6HJJSg7tfa7lK6UPOX5fPUMTv
	giACD1EYs7hfvnY7gGneeZIvfg2zzexnvGTwcBwh6hC7klm+OIOJ533FXZ5/E7HiV7GnntJH9JF
	XU3PhQ3eHKS81W4jSqbAlrwiDBHuKsMRsb2ZtUlPQjlZ6p00UM4YsD1mER1O/ssm98uP3JkAdWe
	d8YZKQl7FS5yPbJxZuLZYq398qsDfPz2XWHCJc3zODqgZT3SPyfxALURJolu5CbcTpzK8E6QRAL
	tqXdz1MIW+tAIccWXlx/EvsYbP1JjPbi/wl+ROJAa1ww8snwdVG4F0hEDW7wVBQg3gIKJUmo1hh
	r9yZt7Fu7LOVlT4GnOGLu/ACkfSaqpUPRdmeqpvx70T4e0b/1dKrOJmbkBA==
X-Received: by 2002:a05:622a:1f90:b0:55e:d1ec:4640 with SMTP id
 d75a77b69052e-56049fc20e4mr7001321cf.2.1797479087694; Wed, 16 Dec 2026
 19:44:47 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-22-namhyung@kernel.org>
In-Reply-To: <20261216210357.1287996-22-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 19:44:36 -0800
X-Gm-Features: Aa3M54oVqkInFSqEixJgoo0fTDxlYMMYDq2MFtWhgE68L2WgUNb3cOa2ytZLaAg
Message-ID: <CAP-5=fVktEzPESq=69VXFg00Z__Pf-s3-oBgJcQK6S7btWfxpA@mail.gmail.com>
Subject: Re: [PATCH v7 21/29] perf dso: Allow standalone DSOs in dso__list_add()
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org, 
	Alireza Haghdoost <haghdoost@uber.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:04=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> dso__delete() calls dso__data_close() before freeing the struct dso,
> ensuring dso_data is removed from dso__data_open before release even
> when the DSO is not part of a struct dsos list (such as dso__new_map()
> or unit tests).
>
> Drop the assert(dso__dsos(dso)) in dso__list_add() so lazy symbol
> loading and other callers can use the DSO data cache on standalone DSOs.

Eww. If we have a standalone dso why not have a standalone dsos owning
it? The assert's intent is to avoid leaking a DSO.

Thanks,
Ian

> Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/util/dso.c | 11 ++++++-----
>  1 file changed, 6 insertions(+), 5 deletions(-)
>
> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index a047cb45da77c9f3..19bfd39da927ed26 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -543,13 +543,14 @@ static void dso__list_add(struct dso *dso) __must_h=
old(&dso__data_open_lock)
>  {
>         struct dso_data *dso_data =3D dso__data(dso);
>
> -       if (list_empty(&dso_data->open_entry)) {
> -               /* Assume the dso is part of dsos, holding it live while =
on dso__data_open. */
> -               assert(dso__dsos(dso));
> +       /*
> +        * dso__delete() calls dso__data_close() before freeing dso, so
> +        * dso_data stays valid while on dso__data_open.
> +        */
> +       if (list_empty(&dso_data->open_entry))
>                 list_add_tail(&dso_data->open_entry, &dso__data_open);
> -       } else {
> +       else
>                 list_move_tail(&dso_data->open_entry, &dso__data_open);
> -       }
>         dso__data_open_cnt++;
>  }
>
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
