Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585101;
	b=febpBkkWsV9VbZecxnZ8x7yS4453D37Fj1d21BYbD0us3+mcDEqI4WFpyeZ/sxDDMfPc
	 9/wvZKt3uB2aZHFMPjEjnBYYKS+tqkbmxA0DHKFxW1EapGGlRymuL5DqhS1vsG3ou4fYr
	 41qamU7/mA8XIVRkadcWPQTqDhiEWYUaXcYySYM8S9WeoIMpz70R39o4KhwocduS4XUNO
	 RM1btTQDqi/zJ01pNtQRaZBkmcv8ZSYE6S3XKtFzzuiIf9sNWlIu7hXLQ7tX5cGL4Fr/m
	 wlymjepoaVv8V6DWXrjscHuFDkl3JNHPScYNHYMxLjtEpaVpA2OXLfxvHBcMTfY/JJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585101;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UlKPz9JrB5LNg2Nc9897MGK0phUOhXIidlGjc3x/IkE=;
	b=fsPhBfvXHL9bnJRgpL7Ma7Sq5hUYKdr6hil8msLV64/t/KPqIUw/mi+ns7wyhBc6yEn0
	 ha3qG4whdruGwtChlZPRljm3Zlh1sqeHtbYh0dgB+R6dJXAT9SUry/obtRL6N5SKHtL2k
	 UjojAPaCmwM5UJ9mkE5uYBq+QWYI9MkFUwpJOWiPaxLenF+P58L1SSSQH8i7Rl/q7Tmg6
	 ofiX6oJrAzelKw+WQzeXwGPCP2T3md+JYgFpP1YPnP7hWYanp08iihNcoC+LSv/hVCNHb
	 MZK37KHGpv8vxy5K2d7WuUvCOqFtWNX+PLgdM5xms2qMfxWZu9RSBTXNslUyM1gV+2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFBhlkQ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52143606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFBhlkQ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A27C1F0092B;
	Sun,  6 Dec 2026 19:25:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585101;
	bh=UlKPz9JrB5LNg2Nc9897MGK0phUOhXIidlGjc3x/IkE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nFBhlkQ+v4G0y3wMNiZjIAyYOzS8qHKI34E9rUWajH0oYuseu33nDdxrFr4+dbcZr
	 Uz3kjO3h9rxxWy+Hg4aBMnF72vA8WTfAzjEwQ18kdUFY6MFplhzaEIqcczxGxZ9iLZ
	 fFxr8OK15JyoTigQR9qR13xzHVfBQHZzNuxw8jKMiXZFcqfuNu/THNsl8hEtyFm1WR
	 qhnAsCgnBZd/+wPHa/rirf9JQccmWQTgCe+o+Mul3nCrdF1fmIaxmPZ5RZBGTmS8WR
	 g2oShHBaicgA1Cb+b+PM0/ZIAt0pTaCCLG1H24L95eiq9+nY+AAw+NElV1gQTWXX2Y
	 nEatWq1AeaZnA==
Message-ID: <sashiko-outbox-252769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 05/12] perf symbol: Add symbols__shrink() and
 symbols__try_delete_unannotated()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206190053.3584-6-irogers@google.com>
References: <20261206190053.3584-1-irogers@google.com>
 <20261206190053.3584-6-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:25:00 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf: symbols__try_delete_unannotated() UAF/race with
  unpinned target.sym
- [Low] perf symbol: missing lock/lifetime docs on
  symbols__try_delete_unannotated()
--

commit 4470daa87b658b9facd4f6528c71e1bde3134247
Author: Ian Rogers <irogers@google.com>

perf symbol: Add symbols__shrink() and symbols__try_delete_unannotated()

This commit adds symbols__shrink() to free the name-sorted symbol index
and trim unused capacity in symbols->symbols, and adds
symbols__try_delete_unannotated() to delete all symbols under
symbols->lock when none are annotated.

> diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
> index c3cdcbfa55828..57f975ec2c655 100644
> --- a/tools/perf/util/symbol.c
> +++ b/tools/perf/util/symbol.c
> @@ -275,6 +275,67 @@ void symbols__exit(struct symbols *symbols)
>  	exit_rwsem(&symbols->lock);
>  }
> =20
> +bool symbols__try_delete_unannotated(struct symbols *symbols,
> +				     void (*pre_delete)(void *ctx), void *ctx)
> +{
> +	down_write(&symbols->lock);
> +	for (unsigned int i =3D 0; i < symbols->cnt; i++) {
> +		if (symbol__annotated(symbols->symbols[i])) {
> +			up_write(&symbols->lock);
> +			return false;
> +		}
> +	}
> +
> +	if (pre_delete)
> +		pre_delete(ctx);
> +
> +	symbols__delete_locked(symbols);
> +	up_write(&symbols->lock);
> +	return true;
> +}

[Severity: Medium]
Can symbols__try_delete_unannotated() free a struct symbol that another
thread still holds via dl->ops.target.sym, causing a use-after-free?

Later commits in this series (starting with commit "perf dso: Add
dso__shrink() and dso__try_evict()") call
symbols__try_delete_unannotated() from dso__shrink() when
dso__refcnt(dso) =3D=3D 1, assuming every live struct symbol pins its DSO.

However, symbol__parse_objdump_line() (and call__parse() / jump__parse())
in tools/perf/util/disasm.c resolves cross-DSO targets with
maps__find_ams(), saves target.ms.sym in dl->ops.target.sym, and drops
the target map and DSO refs via addr_map_symbol__exit().

In multithreaded perf top, an overlapping PERF_RECORD_MMAP2 can then drop
that target DSO's refcount to 1, allowing OOM-triggered shrinking to free
its symbols while display_thread_tui still uses dl->ops.target.sym:

process_thread                        display_thread_tui
                                      symbol__parse_objdump_line()
                                        maps__find_ams(..., &target)
                                        dl->ops.target.sym =3D target.ms.sym
                                        addr_map_symbol__exit(&target)
maps__fixup_overlap_and_insert()
  /* target DSO refcnt drops to 1 */
perf_session__shrink()
  dso__shrink(target_dso)
    symbols__try_delete_unannotated()
      down_write(&symbols->lock)
      symbols__delete_locked()
        free(sym)
      up_write(&symbols->lock)
                                      annotate_browser__callq()
                                        symbol__annotation(
                                          dl->ops.target.sym)
                                          <-- use-after-free

Because symbols__try_delete_unannotated() only holds symbols->lock while
symbol__annotation() takes annotations_lock(), a concurrent insertion can
also slip past symbol__annotation_delete()'s !symbol__annotated(sym)
check, leaving a dangling key in annotations and leaking the annotation.

Pinning the DSO owning dl->ops.target.sym (e.g. via struct dso_symbol, or
restricting target.sym to the current map's DSO) would prevent
symbols__try_delete_unannotated() from freeing it while in use.

[ ... ]

> diff --git a/tools/perf/util/symbol.h b/tools/perf/util/symbol.h
> index 0e27fa4349909..0201da24480e6 100644
> --- a/tools/perf/util/symbol.h
> +++ b/tools/perf/util/symbol.h
> @@ -166,6 +166,9 @@ void symbol__delete(struct symbol *sym);
>  void symbols__init(struct symbols *symbols);
>  void symbols__exit(struct symbols *symbols);
>  void symbols__delete(struct symbols *symbols);
> +bool symbols__try_delete_unannotated(struct symbols *symbols,
> +				     void (*pre_delete)(void *ctx), void *ctx);

[Severity: Low]
Should symbols__try_delete_unannotated() document its locking, lifetime,
and empty-table contract?

Unlike symbols__visit() and symbols__shrink(), this exported helper has
no comment noting that pre_delete(ctx) runs under write-locked
symbols->lock, so it must not re-enter symbols__* helpers or take
dso__lock(dso) (inverting dso__named_symbols()'s lock order).

It also does not document that callers must externally ensure no borrowed
struct symbol pointers or concurrent symbol__annotation() calls exist, or
that pre_delete(ctx) still runs and returns true when symbols->cnt =3D=3D 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206190053.3584=
-1-irogers@google.com?part=3D5
