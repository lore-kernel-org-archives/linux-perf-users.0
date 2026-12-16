Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409752;
	b=HNxwEf7BwxAQaSiBwn2ttLuf/HtVUo5bnMwTZSq2rKjBk3MnTDmwc/wzjVfHKit04syc
	 i8TMjCpL3HWcWSSJVMNdz1KS1Ii/GEbTchVamRAc29VT1Li+vMPmKuy84W6TbzxZxE6c+
	 jmwQWY0NFxLw7REfd6Z0XxOj8ptW5Z7tTdnHbX6wWVZ1Lo+s/HIn/n5N8LSJY/KwIQXaL
	 Dcu9mVJQ/9tqPjDRWOiYMJlLl+QCLpaz8zNY8MYug/7CdXsUWWD0EmJMo73Sd4SvObNIY
	 kknJrcO/0xu1JO7zBA7+EJbCozvrWcIFIjydWJQEY0H/KlfTg5bV9aSEIP08FsGsdSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409752;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4/eSrwPZfllOsHrNrbIoXlUW4Ka1Z5N+692I8igjp+E=;
	b=y6aJGlAOMWk8CrpNNd90JnQkfsYlI4kIt4AxjG3RtXdoQNT02EhD1zp9dJYTvwxYJBv4
	 oaoup9Pxt+ncijBmuuc1x4AZrS9GTLeuEilxLQaH+le1o0h9YnJe31uZ47JwlJs7OW1Xn
	 FGB8DxZAYziEI7P+8GE6MjfeGH2F8n8+dAx/51GYVdtfW85ghDt7S50lY0r8L53sOSBxP
	 WuBgC8aobbryB0HQMDK3R40Q6WXwzj6Rv3qGE4fnpPisWCv+bTOgeMTDHp9kHTfYY9m9P
	 l4h8dl2TOje1MMdUAALZruFgSxVgk11K9Fs4NGHCYGwbwHVTW0F2O7j4Lk87+Fww66g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edXI4v+Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F842606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 08:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edXI4v+Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC5221F00936;
	Wed, 16 Dec 2026 08:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409751;
	bh=4/eSrwPZfllOsHrNrbIoXlUW4Ka1Z5N+692I8igjp+E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=edXI4v+Zftn79LJOI2BoF+LGBERvLIn2MW9YWC5vNesZd2ErF7cDyxzn5KclxNxGN
	 9hSwj501PQ6iCsaBTYOGBnmS66fxpIbBAxprEVN+XDizanaJidQmI90oc6Uu2rYgWV
	 l/wtQO9bwAWxFx3IIOWBFKt3stzGugeItByyT0VlwMjU4sBsPAlpuBB7Qm0/yNRSGQ
	 tshzSbg6r0S3sATtJ4LYVtO4xxno8+8LPgMqkYdT0EOfQlBSQNAl4ui9F0nSaOSsFN
	 sRYZtebuqppyRieIEFMQwqQhsZ8aJuf4thcTSJe79cvsJGPXrodK218FhcaDUDQW04
	 C54rb5p5W0uOw==
Message-ID: <sashiko-outbox-272510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 19/24] perf session: Add dsos, machine, and
 perf_session shrinking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216055313.281856-20-irogers@google.com>
References: <20261216055313.281856-1-irogers@google.com>
 <20261216055313.281856-20-irogers@google.com>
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
Date: Wed, 16 Dec 2026 08:29:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: shrink API locking contracts omit dso__data_open_lock
--

commit 00a8d3260beb219953f5aac0d9a1ca62394b0ade
Author: Ian Rogers <irogers@google.com>

perf session: Add dsos, machine, and perf_session shrinking

This commit adds container-level shrinking helpers for struct dsos, struct
machine, struct machines, and struct perf_session to reclaim unreferenced
symbols, DSOs, and cached debuginfo handles.

> diff --git a/tools/perf/util/dsos.h b/tools/perf/util/dsos.h
> index b3c6a6e9ced5f..6761d73468690 100644
> --- a/tools/perf/util/dsos.h
> +++ b/tools/perf/util/dsos.h

[ ... ]

> + * Locking: acquires dsos->lock internally (and trylocks dso__lock(),
> + * dso__cache_lock(), and symbols->lock). Callers must not hold dsos->lo=
ck,
> + * dso__lock(), dso__cache_lock(), or symbols->lock.
> + */
> +size_t dsos__shrink_batch(struct dsos *dsos, struct dso_shrink_batch *ba=
tch,
> +			  struct dsos_shrink_cursor *cursor,
> +			  unsigned int *initial_cnt);
> +size_t dsos__shrink(struct dsos *dsos);

[Severity: Low]
Should this locking contract also include dso__data_open_lock (and the same
for machine__shrink(), machines__shrink(), and perf_session__shrink())?

dsos__shrink_batch() takes dsos->lock and calls dso__shrink_defer() and
dso__try_evict_defer(), which both trylock dso__data_open_lock.

Calling these helpers while holding dso__data_open_lock (e.g. between
dso__data_get_fd() and dso__data_put_fd()) inverts the dsos->lock ->
dso__data_open_lock order from dsos__purge() -> dso__put() ->
dso__data_close(), and prevents fd closure and DSO eviction.

Listing dso__data_open_lock in the locking comments and adding
__must_not_hold(&dso__data_open_lock) on the declarations, as on dso__put()
and dso__data_close(), would match the actual lock requirements.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216055313.2818=
56-1-irogers@google.com?part=3D19
