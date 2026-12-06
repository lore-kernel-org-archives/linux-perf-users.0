Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585223;
	b=revtlftIvk8Y7ELOqL3Om/+EnCm387GzJfQH18lmAv6QVuskd55Wxt2SLiOrLMwA+M0E
	 uShsSIdP3aep+Qo1IOkygHqkNhYV+wRdBJf0FctR8GhNg4HUkDMsEZQ22DiB61bHgzy9h
	 MBw8mJLPGzsE2gbVyXS388O2DB2wX/5nVg0rosmOqC9jneF4auKvCt8f0Urn1c19hoDDf
	 9NwPfZVJq2zqPoOqx4/kDOqF69X1UXA5O9PphcA+toNj45dA5VjweFIvVgBHw+50aODBT
	 xk/tK9b7FSO9jwjO8dOeggknCAilWMTt6YBELHB4X0r0BLFiMA+VlsKZNnTppGT1s8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8XulT4l+YnNmYMCaBnsilIdXk2Z5MP/dQOZi3xgSpoQ=;
	b=jUFwxRWjTV+kmj3v8XObm2YWZ3oItTFJXUYiuqmBjTGWIwEcwRM2obSEe32VqbiCt/qD
	 cozGyZ0M4/nSAjszKfO0EhatMpvgmi37i6E5F/jGi6suTYZVsVSmBDecEX3XLfNgkZmIG
	 azFp5OKxWvVPSV+3JQv17t7NMttNWoCjpqZSgPWG7ysfFvOsXXiYsheXRsqnBURmZ/LNy
	 I0DkXWzDFMfP9heUOzYdBMwANRuX0WeAeOUk5E39dLIoorCmyaxUucTKjP6pwyWiCQqq0
	 8EuMFrxyBxUX9GX3wgOl53rDh+f6pettoVcjAkMdr8laudRmCMmAknod4OcPbeA8DfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFMrSGfd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C78606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFMrSGfd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73C9C1F0092B;
	Sun,  6 Dec 2026 19:27:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585223;
	bh=8XulT4l+YnNmYMCaBnsilIdXk2Z5MP/dQOZi3xgSpoQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SFMrSGfdQeeHBedtAqbp4GUSxvG7NC8JXMsYkGyOnwrXWhdQTgwjFxtpx33lXSct1
	 X5S+OhwobyJvwDnLz8C9BoyswoNkFMPtpub7NPEbYktxnOAAMk/jqIvSVuIxyvI6n6
	 iaH/hxCBie7H4X2NrwGzd0Tp38MYmScuJBI/sD0ATCURTlw5bWJeHX6RgEoJ2yC424
	 oLTRKG1742y2ULyy9SeR0ERHJAvdbM+a917hmIurqTGjjedl0Qwf7UG9yJqUPQsk6s
	 LV+VEGIsju0Rw6qH9xaborIy2GDiBw6Odq96Y0g7WjGDy0Fa/CFhsqHKagly83OWzs
	 c9gISwT1sj+ag==
Message-ID: <sashiko-outbox-252774@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 06/12] perf dso: Add dso__shrink() and
 dso__try_evict()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206190053.3584-7-irogers@google.com>
References: <20261206190053.3584-1-irogers@google.com>
 <20261206190053.3584-7-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:27:03 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] perf dso: dso__try_evict() blocks on symbols->lock before
  refcnt check
- [Medium] perf dso: TOCTOU eviction of hit, build-id, or kernel DSO in
  dso__try_evict()
- [Medium] perf dso: missing acquire barrier after refcount_read() in
  dso__shrink()
- [Medium] perf dso: dso__shrink() can UAF unpinned dl->ops.target.sym
  pointers
- [Low] perf dso: dso__shrink() blocks on symbols__shrink() write lock
  for live DSOs
--

commit fb84dd33a030ea52bea759f612333a6303eb26b0
Author: Ian Rogers <irogers@google.com>

perf dso: Add dso__shrink() and dso__try_evict()

This commit adds dso__shrink() to reclaim cached data pages, file
descriptors, debuginfo handles, and unannotated symbol tables from a DSO,
and dso__try_evict() to evict unreferenced user DSOs from their owning
dsos collection.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 1bbb0a9433364..33040577856cd 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c

[ ... ]

> @@ -1949,6 +1951,222 @@ void dso__delete(struct dso *dso)

[ ... ]

> +	if (dso__dsos(dso) && refcount_read(dso__refcnt(dso)) =3D=3D 1 &&
> +	    dso__can_shrink_symbols(dso) && dso__has_symbols(dso) &&
> +	    !dso__has_annotated_inlines(dso) &&

[Severity: Medium]
Is an acquire barrier missing after refcount_read(dso__refcnt(dso)) =3D=3D =
1?

dso__put() releases the last external reference via refcount_dec_and_test()
with release semantics, whereas refcount_read() is a plain READ_ONCE() with
no acquire ordering.  Writers of dso->inlined_nodes (append_inlines()) and
dso->binary_type (dso__find_binary_type()) do not hold dso__lock(dso), so
on weakly-ordered architectures like arm64 the reads in
dso__has_annotated_inlines() or dso__can_shrink_symbols() can reorder
before refcount_read() =3D=3D 1.

That allows dso__has_annotated_inlines() to miss a newly inserted annotated
inline node and delete the symbol table anyway.  dso__try_evict() has the
same missing acquire fence after its refcount_read() =3D=3D 1 check; adding=
 an
acquire barrier such as atomic_thread_fence(memory_order_acquire) after
observing refcnt =3D=3D 1 would pair with dso__put().

> +	    symbols__try_delete_unannotated(dso__symbols(dso),
> +					    dso__delete_inlines_and_srclines, dso)) {

[Severity: Medium]
Can symbols__try_delete_unannotated() free a struct symbol that is still
referenced by another DSO's annotation?

struct ins_operands stores a raw ops->target.sym pointer without taking a
reference on the target DSO.  In symbol__parse_objdump_line() (as well as
call__parse() and jump__parse()), maps__find_ams() can resolve a target
address to a symbol in a different unannotated user DSO, store
ops->target.sym, and immediately release the map reference via
addr_map_symbol__exit().

If that target DSO later drops to refcount 1 (for example after the mapping
thread exits or unmaps it) and dso__shrink() deletes its symbol table,
later disassembly formatting in call__scnprintf() or data-type annotation
in update_insn_state() dereferences the freed ops->target.sym, causing a
use-after-free.  Pinning the target DSO alongside ops->target.sym and
releasing it when the disasm_line is freed would keep the symbol alive.

> +		dso__set_lazy_names(dso, DSO_LAZY_NAMES__NONE);
> +		atomic_store_explicit(&RC_CHK_ACCESS(dso)->loaded, false,
> +				      memory_order_release);
> +		freed++;
> +	} else {
> +		freed +=3D symbols__shrink(dso__symbols(dso));
> +	}

[Severity: Low]
Will symbols__shrink() block here on live or non-evictable DSOs?

Symbol readers such as dso__find_symbol() and dso__for_each_symbol() take
down_read(&symbols->lock) without holding dso__lock(dso).  Because
mutex_trylock(dso__lock(dso)) succeeds on referenced, kernel, and vDSO
DSOs, dso__shrink() takes this branch and symbols__shrink() unconditionally
calls blocking down_write(&symbols->lock) even when nothing is reclaimable.

When called during a dsos__shrink() sweep under the dsos->lock write lock,
this stalls behind active symbol readers on hot DSOs, contrary to the
commit message's claim that dso__shrink() does not block on contended
locks.

[ ... ]

> +/*
> + * Try to evict an unreferenced @dso from its owning struct dsos (whose =
write
> + * lock must be held by the caller) without blocking on any lock.
> + */
> +bool dso__try_evict(struct dso *dso)
> +{
> +	bool can_evict =3D false;
> +
> +	if (!dso ||
> +	    dso__has_symbols(dso) ||
> +	    dso__header_build_id(dso) ||
> +	    dso__hit(dso) ||
> +	    dso__kernel(dso) ||
> +	    dso__is_vdso(dso) ||
> +	    refcount_read(dso__refcnt(dso)) !=3D 1)
> +		return false;

[Severity: Medium]
Does calling dso__has_symbols() first break the non-blocking contract of
dso__try_evict()?

dso__has_symbols() unconditionally acquires blocking
down_read(&symbols->lock).  Because it runs before
refcount_read(dso__refcnt(dso)) !=3D 1 and the lockless flag checks,
dso__try_evict() can block on live DSOs whose symbol tables are
write-locked (for example during dso__load()) while the caller holds the
owning dsos write lock, and pays an rwlock cycle on every ineligible DSO
even though dso__has_symbols() is re-checked below under the locks.

Separately, dso__has_annotated_inlines() below calls symbol__annotated(),
which takes blocking down_read(annotations_lock()) while dsos->lock,
dso__data_open_lock, and dso__lock(dso) are all held.

> +
> +	if (!mutex_trylock(&dso__data_open_lock))
> +		return false;
> +
> +	if (dso__data(dso)->fd < 0 &&
> +	    list_empty(&dso__data(dso)->open_entry) &&
> +	    refcount_read(dso__refcnt(dso)) =3D=3D 1 &&
> +	    mutex_trylock(dso__lock(dso))) {
> +		can_evict =3D !dso__has_symbols(dso) && !dso__has_annotated_inlines(ds=
o);
> +		mutex_unlock(dso__lock(dso));
> +	}

[Severity: Medium]
Can a DSO marked hit, header_build_id, or kernel right before its last
external reference is dropped still be evicted here?

Holding the owning dsos write lock stops new lookups, but a thread that
already holds a reference can still update those flags and call dso__put().
Because dso__try_evict() only checks them before refcount_read() !=3D 1 and
never re-checks them after observing refcnt =3D=3D 1:

CPU0 (dso__try_evict)                CPU1
dso__hit(dso) -> 0
                                     dso__set_hit(dso)
                                     dso__put(dso)  (refcnt 2 -> 1)
refcount_read(...) =3D=3D 1
trylock(dso__data_open_lock)
trylock(dso__lock(dso))
dso__set_dsos(dso, NULL)
__dso__delete(dso, false)  <-- evicts hit DSO

Reading the non-atomic bitfields header_build_id, hit, and kernel before
confirming refcnt =3D=3D 1 is also a data race with concurrent writers to
bitfields in the same storage unit.  Checking refcnt =3D=3D 1 first (with
acquire ordering) and checking those flags only afterward avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206190053.3584=
-1-irogers@google.com?part=3D6
