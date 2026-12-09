Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846962;
	b=tCruWQLJrLj4KPsrXJOOjnINXJXsz4yn9JT49jHRvvo5cayJwcCekL9Xgw/xFR2KIZeL
	 69CwPn+D5OoDU7x0YAcWLtzMKff4UaVS9i2eCnl+6AUpe+QRFF8vp4gLL2cq9+8t5t/fg
	 x2M24Xk0SfZoE7I+d/yMvm8GzI+JiVNIZ3Xb1PBY+EDygMMuQjFN2d/nyuGbk+Qxg24we
	 YNjpg5Qu0+DgXfNecbhDmTBzyGyLYIR8SQeURDgO5lvbCqyJvBXUOdWRrcoZBheu6u8NT
	 chkOKNsZNrfDnQwWDDtdNg5cFqhxRb8tpQP1rEQixyxtlghTKAc/GM+qNohZRaLMvrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846962;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2cVn1dse8Z6G+gtkR0bRzmV122zmehLosFr5bf147+U=;
	b=sQeI2SJ8kJPZal0OKjjuu40jJL2TbgDcCPIALXf2OTnmzXyB/KiIN82Ry/xW/vNRcWI+
	 0rF2O7M0tghmPpwl2oAOSRVr7VV3szVsUWDpSAMNw9yVS071MVR98BMPezFKN4GJSpXuY
	 d9/cpfmZox8MahOQMhlABEdrPp01Rd2dgb2QY/mszT25c2KBpB+Y+s98pTB5ko5DU6xiv
	 mkCn8sL5eRs9ZNOII+KZa6oM27ZLi8KlY/n353f60s2zfqo096tGrQUkhJGJdOZSVo7PQ
	 HxLbWTAPpS2x6BwoYF3eaBBUAoX+QauF6p5jYtcU3cwjnn06ftqJrvohU05iyoidjZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsUEbzUa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAE6606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 20:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsUEbzUa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B43C61F0092B;
	Wed,  9 Dec 2026 20:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846961;
	bh=2cVn1dse8Z6G+gtkR0bRzmV122zmehLosFr5bf147+U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hsUEbzUas0fm6SK7qirro6it0LaGlCWYqLl53YR0chnEGNMmiM5k5TDBoAmJRRcce
	 LsjTVjvPO4IvRI38Gx5Xn+N4InhDS61I7Bi1us5J8iaEy7X84t7JfRqudDOoDa8GCS
	 g7nqKvlb3il29fBqI+lD/BS6Zp5WkfWTP7ik4qPkUwCqj5jz8nzr5nrr4sIdQm1/v1
	 YpNXiZx5oTrZt8NksNRhh6aECle37rhhkhdLH2q6uqAPDfryEVUlN5ReX2f3hBzmK4
	 2M7aZUbZ0Cu8dxhCycSbSIrLFhNsuKy1w1Ect5K5lPJvzwE8j9FS2iKCdIGA6+7LG7
	 rRNjiLfwMtlpw==
Message-ID: <sashiko-outbox-259588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 5/5] perf annotate-data: Print the data type cache
 lookups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261209195805.31443-6-acme@kernel.org>
References: <20261209195805.31443-1-acme@kernel.org>
 <20261209195805.31443-6-acme@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 20:09:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf annotate: dtype_cache__summary() wiped by exit_browser()
  in TUI mode
--

commit 335027dd3242f8d409c150c91c805d89f09a8906
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf annotate-data: Print the data type cache lookups

This commit adds a --debug dtype-cache option that prints a data type cache
utilization summary at session end and, at level 2, logs each cache lookup
and alias hit to the debug file.

> diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
> index 423587a4cd995..cd56c185898b1 100644
> --- a/tools/perf/util/annotate.c
> +++ b/tools/perf/util/annotate.c

[ ... ]

> @@ -1130,12 +1133,50 @@ static void dtype_cache__add(struct dso *dso, u64=
 ip,
>  		dtype_cache_stat.sample_entries++;
>  }
> =20
> +/*
> + * Write to the debug file (stderr by default) rather than through pr_in=
fo():
> + * that one goes to the TUI helpline, which exit_browser() clears, and w=
ould
> + * deadlock on ui__lock when called from the annotate browser refresh.
> + */
> +static void dtype_cache__printf(const char *fmt, ...)
> +{
> +	va_list args;
> +
> +	va_start(args, fmt);
> +	vfprintf(debug_file(), fmt, args);
> +	va_end(args);
> +}
> +
> +static void dtype_cache__summary(void)
> +{
> +	u64 l =3D dtype_cache_stat.lookups;
> +
> +	dtype_cache__printf("dtype-cache: %" PRIu64 " lookups, %" PRIu64 " hits=
 (%.1f%%), "
> +			    "%" PRIu64 " misses\n",
> +			    l, dtype_cache_stat.hits,
> +			    l ? 100.0 * dtype_cache_stat.hits / l : 0.0,
> +			    dtype_cache_stat.misses);
> +	dtype_cache__printf("dtype-cache: %" PRIu64 " replays, %" PRIu64 " INSN=
 + "
> +			    "%" PRIu64 " SAMPLE entries\n",
> +			    dtype_cache_stat.replays, dtype_cache_stat.insn_entries,
> +			    dtype_cache_stat.sample_entries);
> +}
> +
>  void dtype_cache__delete(void)
>  {
>  	struct hashmap_entry *cur, *tmp;
>  	struct dtype_cache *dc;
>  	size_t bkt;
> =20
> +	/*
> +	 * No lookup, nothing to report: perf diff deletes a session per file
> +	 * before reading samples, and perf annotate may delete twice.
> +	 */
> +	if (debug_dtype_cache > 0 && dtype_cache_stat.lookups)
> +		dtype_cache__summary();

[Severity: Medium]
Does exit_browser() still wipe the dtype_cache__summary() output in TUI mod=
e?

run_builtin() calls exit_browser() only after the subcommand returns, so
cmd_annotate() and cmd_report() (via perf_session__delete()) invoke
dtype_cache__delete() while use_browser is still 1.  Without --debug-file or
stderr redirection, dtype_cache__summary() writes to stderr on S-Lang's
alternate screen buffer, and exit_browser() -> ui__exit() immediately
restores the primary screen and erases the summary.

__cmd_annotate() only calls ui__exit(false) early when --insn-stat or
--type-stat is set, and cmd_report() also calls perf_session__delete()
mid-TUI on K_SWITCH_INPUT_DATA and K_RELOAD.

Leaving the alternate screen before printing at exit (or printing the summa=
ry
after exit_browser() in run_builtin()) would keep the summary visible.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209195805.3144=
3-1-acme@kernel.org?part=3D5
