Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584695;
	b=Ut7Dy9rtCz8BWIXqGMwH181JYQqnp4h1D5JrvT+qgM0hFAUK4wNt3ycUFLGXoUJ8ftQA
	 8c4P6fNbW8hs9BdHXUetpp4/qG4mykoCJohtIjTyg1FWXtqmhRN1ScsgsoEN38nsO5zTh
	 ivEQFCalAudppbacTJypDGWG9Y2USP0Nu92P5UbDkSl9/KGzPeVXgukvWDudtXFSixp6L
	 /KX5snhRDkRP/eX7tgAJ2WoMrczVz6bJThaJSbZwkT7EQHpK6pbU89eenK25k1I7sGsHm
	 4BT5Hc+TosqbGgMWKCc40QtXdHEnzlraDu4zPiHjur8Z8+AIhCbeoGcbLrUsgj91yFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584695;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZQ8meuiFAP3XnJ0rV9XN87TeKuS64LOwMMebNh2IwyY=;
	b=n+8DzaSPbSrwbwG4VyhxxJbliImjsGqMh//eWtLsvsHwaT02CxMNQxqZIUjsgbjcJU8q
	 Wh3W53/zf4IjPUm+xYjYOPKe19mF+cKICrMU+UIoJ3Ggdc3IUPOQd8rM9xcYkcKtUF9et
	 UA5/pdj2rwSk9QjqbpqlC8VWKzp7zknZMKaUlxW6BGCQwaIdXajxXztkmFiMA1qq1y1E7
	 LEfvTcKzccu1uVtTzTY44z3BUYSg1gxeP9pXFSDlAMC+9sJhg7XFMMPfc9LqnU9cGQplI
	 6POeK/gH2rzJx3BMqA/WGTGO2SPebIH7uHTv/BodlHj8zeh1kejknu85BoKvnh+WrOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="osh/bhIf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363C9606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osh/bhIf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3FAD1F0092B;
	Sun,  6 Dec 2026 19:18:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796584695;
	bh=ZQ8meuiFAP3XnJ0rV9XN87TeKuS64LOwMMebNh2IwyY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=osh/bhIfEh/GuVrUNCNAFST4ydmnZ9vl0QqGxG721rZeDfGPssoc8xsDOSMyEtI6O
	 hYkL0pidwmDvPld19trnDcWRz3KVMHX+QiUo973HwehKzov+BpUNlFAMjk7erDEa+I
	 zGNTB5DlVGzMBe5V1tmlVuDSt6iRjlyWtj93anFk4INHN/cXV7ejflaea6yyWt3Vun
	 ig2zdCSb+inAq4cpd8CHOR21srXi79+HaAWzh5YQ1Ni13UcoI9rCUgceMJ3oLgrFKy
	 231pwwPOYRfN7u1qWoGQFgOEuhRjuFhybwjNZuwXt9+ZhSGX7QH4kizeAwzUdilkiw
	 HmrbxxqWn7Eow==
Message-ID: <sashiko-outbox-252765@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 07/12] perf session: Add dsos, machine, and
 perf_session shrinking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206190053.3584-8-irogers@google.com>
References: <20261206190053.3584-1-irogers@google.com>
 <20261206190053.3584-8-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:18:14 +0000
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
- [Low] perf session: perf_session__shrink() locking doc permits
  read-locked machines
- [Low] perf session: dsos__shrink() runs malloc_trim(0) per guest under
  machines->lock
--

commit cd05a9dabe1c62af8874d4078dc031145fbdb19e
Author: Ian Rogers <irogers@google.com>

perf session: Add dsos, machine, and perf_session shrinking

This commit adds dsos__shrink(), machine__shrink(), machines__shrink(), and
perf_session__shrink() to shrink and evict unreferenced DSOs across host and
guest machines in a session.

> diff --git a/tools/perf/util/dsos.c b/tools/perf/util/dsos.c
> index 9ae27ee934135..db3021bb1382b 100644
> --- a/tools/perf/util/dsos.c
> +++ b/tools/perf/util/dsos.c

[ ... ]

> +	up_write(&dsos->lock);
> +
> +#ifdef __GLIBC__
> +	if (freed > 0)
> +		malloc_trim(0);
> +#endif
> +
> +	return freed;
> +}

[Severity: Low]
Should malloc_trim(0) be hoisted out of dsos__shrink()?

machines__shrink() calls machine__shrink() -> dsos__shrink() for the host a=
nd
each guest while holding machines->lock for read.  Because glibc
malloc_trim(0) scans all arenas globally, a session with many guests repeats
it per guest under machines->lock, stalling writers such as machines__add().

Separately, dso__shrink() increments freed when close_dso() only closes a
cached file descriptor without freeing heap memory, which still triggers
malloc_trim(0).

An internal __dsos__shrink() without malloc_trim(0) could be used inside
machines__shrink(), running malloc_trim(0) once after up_read(&machines->lo=
ck)
only when heap memory was actually reclaimed.

[ ... ]

> diff --git a/tools/perf/util/session.h b/tools/perf/util/session.h
> index 05ea2c1ee8c95..5418ed0f5bcbe 100644
> --- a/tools/perf/util/session.h
> +++ b/tools/perf/util/session.h
> @@ -211,4 +211,16 @@ int perf_event__process_finished_round(const struct =
perf_tool *tool,
>  struct perf_env *perf_session__env(struct perf_session *session);
>  uint16_t perf_session__e_machine(struct perf_session *session, uint32_t =
*e_flags);
> =20
> +/*
> + * Reclaim unreferenced symbols, DSOs, and cached debuginfo across @sess=
ion's
> + * host and guest machines.
> + *
> + * Locking: callers must not hold machines->lock (write), dsos->lock,
> + * dso__lock(), or symbols->lock. Holding those locks can invert the lock
> + * order with dsos__shrink() / dso__named_symbols() when multithreaded or
> + * re-enter rw_semaphore-protected structures when single-threaded (where
> + * rwsem operations are no-ops).
> + */
> +size_t perf_session__shrink(struct perf_session *session);

[Severity: Low]
Can callers safely hold machines->lock for read when calling
perf_session__shrink()?

Qualifying machines->lock with "(write)" here and in the commit message
implies read-locked callers are safe, but machines__shrink() takes
down_read(&machines->lock).  On writer-preferring pthread_rwlock such as mu=
sl,
nested down_read() deadlocks if a writer is queued on machines->lock.

Under RWS_ERRORCHECK, down_read() maps to a non-recursive mutex_lock(), so
nesting either self-deadlocks or lets the inner up_read() release the calle=
r's
lock early.  Forbidding machines->lock in any mode would match dsos->lock a=
nd
symbols->lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206190053.3584=
-1-irogers@google.com?part=3D7
