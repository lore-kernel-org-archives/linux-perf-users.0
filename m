Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620307;
	b=GrCRt788qr7p+wwG8TGpMzjLxejpZdy4vf/NoJVw92e2cORyLXI6BZiZhW1rRCOzFMeT
	 cet3m9RK3pP8rbyD4Xel4Gd1tTZ3XPhwSXzx6pJid5z+IBLLKi5y6VKg64JZiLh2/SLLx
	 so7gYecuJzMGo5qiMoVxt8Z9V8Vfo6JxVbo0DClf4q0t7Kk6GutPrJCcZcMptnbbuxhfD
	 yJFnUaD30il+Z5ssYbClz728Gt0i+kAFRTtHcBD8KbnB4WVboIHdIdW0zdLQaMMYfXOzZ
	 FAyqt0tJFe9sD7ZGiB6+9icc/GC8VMWwhAvP+n9LffvDfVeHVjYDzsP//c8U5hyeIeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=w9N3E1UAFOEBRyCCwdQ8qPNPcURl0X5B0o2K4EnmL1U=;
	b=TYyH7DishVfca9JMhZX6Vl1V0aMqHCbTrIaPuYHbupaVe1mIIGd1pCCZbZmUnbOdoEkn
	 NUZ6DKRRKTeZrFUFGyBCJ/BfUjf97X6JfFOOpMlBLRahkBGQ1PlnyQen7aoFWt9BzUJ/x
	 Yf2oOoupV2+BP9Zjtuvs6wlCMusGvnAk3COfNPkK4TQhH1Yphqeq4W2wIw+nrtPCF6pBq
	 z+TaPu4o9w00jZBBGp2Xfayrh/+kK6TSZeM+OliOFqr9dGes3vXP0nG43LrvMKhtBSi6J
	 gZrl6NnnaQGjnuF9X4H5yX9uPGWozZvoERPrJF5twCMv0OTci2/ykFc7/ytDmq3LvUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A50kP67/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF995606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 05:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A50kP67/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D79A1F00936;
	Mon,  7 Dec 2026 05:11:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620307;
	bh=w9N3E1UAFOEBRyCCwdQ8qPNPcURl0X5B0o2K4EnmL1U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A50kP67/o8pfABONECjkZbfaTAbZsKFFvICv82wDXykmy3LcTj/FGKHDFkErP/xKL
	 wsZl0QtWyhbKkBFYGSeP0efOEgIStpHbjaHgLRZ4F1jdqOGpmqyNT/efiooOucm4lV
	 1npsqUg2IiqtBbfhlTWTA+g2DAA5ryqGIX0uQcQFolLA2s5NyR+/UTziS2CQFXkXTG
	 zC7vkvK2mRI1dHKnJ47w+lNeVu9DK4NlOndSLdxByhcsACC08O8c6/RkTh8qhkndgT
	 TmOGY8kQoQYwHqd/KHcyLsHqlOa7ZHhiuhJNGQg9MyeCSYMbO49heMlx2+ojDTSAMj
	 L8vXL95QBBN8g==
Message-ID: <sashiko-outbox-253328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 21/32] perf evsel: Generalize metric_id to a set of
 metric_ids
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043316.1158103-22-irogers@google.com>
References: <20261207043316.1158103-1-irogers@google.com>
 <20261207043316.1158103-22-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:11:46 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf stat: missing stdlib.h and string.h includes in
  stat-shadow.c
--

commit 900c9a1fc8bbb4b82610152ff6e55d999d074e57
Author: Ian Rogers <irogers@google.com>

perf evsel: Generalize metric_id to a set of metric_ids

This commit replaces evsel::metric_id with a set of metric identifier strin=
gs
managed through helper functions, and updates callers in metricgroup,
parse-events, python, and stat-shadow to iterate over or query the set.

> diff --git a/tools/perf/util/stat-shadow.c b/tools/perf/util/stat-shadow.c
> index f5ae399bf336e..587db3e2a05b4 100644
> --- a/tools/perf/util/stat-shadow.c
> +++ b/tools/perf/util/stat-shadow.c
> @@ -45,6 +45,29 @@ static bool tool_pmu__is_time_event(const struct perf_=
stat_config *config,
>  	return true;
>  }
> =20
> +struct add_metric_id_val_args {
> +	struct expr_parse_ctx *pctx;
> +	double val;
> +	int source_count;
> +	int aggr_nr;
> +};
> +
> +static int add_metric_id_val_cb(const char *metric_id, void *data)
> +{
> +	struct add_metric_id_val_args *args =3D data;
> +	char *n =3D strdup(metric_id);
> +	int ret;
> +
> +	if (!n)
> +		return -ENOMEM;
> +
> +	ret =3D expr__add_id_val_source_count_aggr_nr(args->pctx, n, args->val,
> +						    args->source_count, args->aggr_nr);
> +	if (ret)
> +		free(n);
> +	return ret;
> +}

[Severity: Low]
Should tools/perf/util/stat-shadow.c explicitly include <stdlib.h> and
<string.h> for free() and strdup()?

The top of stat-shadow.c only includes <errno.h>, <math.h>, and <stdio.h>,
relying on transitive includes from internal headers, which can break builds
against musl or different glibc header layouts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043316.1158=
103-1-irogers@google.com?part=3D21
