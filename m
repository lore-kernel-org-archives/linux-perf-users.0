Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273978;
	b=wvJ+7VXoHsFWYl2KCgJqzOy5/aSwqB6mv/XjoboUGE9TsjXnEnOdeJAuj6wdwoWVj74t
	 d5/6XwiViG1+qKOL3hKLuptE1EuPXzZmMIjiZTIUNhHM930KDu/WAkwvM35J/z6itydmH
	 eb/1LI/68ZdANwnIRb002waCCjeneKWhc6Vx/vrhwE/SjmgvmlDrMupnVpRBQLU1XyeOt
	 7aRax1wX8elmPGRJ6FFKv7uqj6zZJn+Wngxpows8TazekvOG9hPCcfsyuGNfUQHlXN+Nn
	 b6BNXfQboye1FWUTjtu7G1wIHhOs+FVE7Wu5GwnILVOqDLxHMw3MoypnHjvdu0vR1NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273978;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VAn5y3p4re+AN/Q4FNgwoCHw59p2kY2zo52atiUftLg=;
	b=bDyUwyt8k025x7k/2b3mIGnYUJUTNyiFuXQrKTQQre+6lbCOmZLHQR7bmEoVwtDWys4u
	 cZe7c3COPR8ExbPX8lhWZWO2JMMooJtrdA4xzcL979xrQTuW8RXMK4Y8YUehRxFyr6WXC
	 oUh14x5HBxvgeIdPqS9QDvM7kZ5ay0zz4Ht7vaNAj7Cp0H+AwQ2ORAi3NgGHQd/PuR0O9
	 kzsvNUV2r2t9ETihKooO4ciNpKFsUvz+cvj4lif3ZXQdJo/73y0gYrQ/WQi6laTKq4sxL
	 D0cKhMUieZxGBBbNQVzaMHwvBGWQuM0fd/F7eO2zLWeyO+BiTfFyk7MVB8UBr1rnhCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mmo5yhix;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C69606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mmo5yhix
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 884D61F00936;
	Mon, 14 Dec 2026 18:46:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273977;
	bh=VAn5y3p4re+AN/Q4FNgwoCHw59p2kY2zo52atiUftLg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mmo5yhixnqWrUtCniW92gpxOSpzwXZb76vsELsjBmV7DSgvZoxS2AEOSO1SiFbgqK
	 EOTTwnQxGuS0j7QJb1cT8IZJkl4HgQvMdhqpVegWhPuO/IauaMHqdULi+43FkBxqo6
	 ew9zV2e9/rKnDld+QxDVCMrWW5wadWf75av/fwIXv/E+QZZg0F2cPglS36RC8zQZH3
	 uhMqwKR/LQ8nMT7OeNHzY3rFJn1wjn2ysAYqqb9yGmbpT5StwPrIkKKa2dclnYCNsL
	 Nzksgt07BfVc0eJBCpYUp8HdbCIvpsQyXL5jKpEo6Ey8FSJ7jEkeYGZqNHazl1nwTO
	 qA6VyfV0nawBg==
Message-ID: <sashiko-outbox-269290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 07/15] perf dso: Add dso__shrink() and
 dso__try_evict()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214182919.602130-8-irogers@google.com>
References: <20261214182919.602130-1-irogers@google.com>
 <20261214182919.602130-8-irogers@google.com>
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
Date: Mon, 14 Dec 2026 18:46:17 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] perf dso: dso__can_shrink_symbols() evicts non-reloadable
  mountns DSOs
- [Medium] perf dso: dso__shrink() retains stale dso->symsrc_filename
  across reload
- [Medium] perf dso: dso__shrink() and dso__try_evict() block in
  waitpid() under locks
- [Low] perf dso: dso__shrink() omits mandatory dsos write-lock contract
  for eviction
- [Low] perf dso: dso__shrink() and dso__try_evict() block on
  symbols->lock
- [Low] perf dso: dso__new_id() assigns _Atomic dso->kernel without
  atomic_init()
- [Low] perf dso: dso__try_evict() holds global dso__data_open_lock
  across inline walk
--

commit 45d9a8095c0a4dcdb76d67cd76d2d8ff302f08ea
Author: Ian Rogers <irogers@google.com>

perf dso: Add dso__shrink() and dso__try_evict()

This commit adds per-DSO memory shrinking and unreferenced DSO eviction
helpers (dso__shrink() and dso__try_evict()) along with inline annotation
checks, and converts dso->kernel to an _Atomic u8.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 93f328eea0a1b..e5b4b62610744 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c

[ ... ]

> @@ -1966,6 +1971,231 @@ void dso__delete(struct dso *dso)

[ ... ]

> +bool dso__can_shrink_symbols(const struct dso *dso)
> +{

[ ... ]

> +	name =3D dso__long_name(dso);
> +	if (!name || name[0] =3D=3D '[' || !strncmp(name, "//", 2) ||
> +	    is_perf_pid_map_name(name) || strstr(name, " (deleted)") !=3D NULL)
> +		return false;
> +
> +	return true;
> +}

[Severity: Medium]
Can dso__can_shrink_symbols() allow evicting symbols from a DSO in another
mount namespace that cannot be reloaded?

For a DSO with nsinfo__need_setns(dso__nsinfo(dso)) true and a symtab type
not backed by the build-id cache (such as DSO_BINARY_TYPE__SYSTEM_PATH_DSO),
dso__load() relies on /proc/<pid>/ns/mnt or /proc/<pid>/root/... to open the
file.  Since full symbol eviction only happens when refcnt =3D=3D 1 (common=
ly
after the container process has exited), any later reload fails permanently
and symbolization is lost.

Checking the same condition as dso__can_reopen_symtab() in
tools/perf/util/symbol-elf.c (allowing only build-id cache symtab types or
!nsi || !nsinfo__need_setns(nsi)) would avoid evicting non-reloadable DSOs.

[ ... ]

> +	if (dso__a2l(dso)) {
> +		dso__free_a2l(dso);
> +		freed++;
> +	}
> +#ifdef HAVE_LIBBFD_SUPPORT
> +	if (dso__a2l_libbfd(dso)) {
> +		dso__free_a2l_libbfd(dso);
> +		freed++;
> +	}
> +#endif
> +#ifdef HAVE_LIBDW_SUPPORT
> +	if (dso__libdw(dso)) {
> +		dso__free_libdw(dso);
> +		freed++;
> +	}
> +#endif

[Severity: Medium]
Can dso__free_a2l() block in waitpid() while holding dso__lock(dso) and the
caller's write-held dsos->lock?

dso__free_a2l() calls addr2line_subprocess_cleanup() -> finish_command(),
which loops in blocking waitpid(), and dso__free_a2l_libbfd() and
dso__free_libdw() perform full BFD and DWARF teardown.  dso__try_evict()
also reaches dso__free_a2l() via __dso__delete() under the caller's
dsos->lock, stalling concurrent DSO lookups, loads, and srcline resolution
across threads during dsos__shrink() sweeps (or stalling indefinitely if an
addr2line child is stuck in uninterruptible sleep).

Detaching the cached handles under dso__lock(dso) and freeing them after
dropping the locks (similar to how cmd__addr2line() detaches dso->a2l) would
avoid stalling other threads.

> +
> +	if (dso__dsos(dso) && refcount_read(dso__refcnt(dso)) =3D=3D 1) {
> +		/*
> +		 * Pair with the release decrement in dso__put() before reading
> +		 * fields written without dso__lock(dso) (such as inlined_nodes).
> +		 */
> +		atomic_thread_fence(memory_order_acquire);

[Severity: Low]
Does dso__shrink() require the caller to hold the owning dsos->lock for
write?

Unlike dso__try_evict(), dso__shrink() is exported in dso.h with no locking
contract, and its comment mentions dsos__shrink()'s write lock only as an
example.  If a caller invokes dso__shrink() without write-holding dsos->lock
(for example under dsos__for_each_dso(), which exposes refcnt =3D=3D 1 entr=
ies
under down_read(&dsos->lock)), refcount_read() =3D=3D 1 races with concurre=
nt
lookups:

CPU0                              CPU1
dso__shrink(dso)
  refcount_read(refcnt) =3D=3D 1
                                  __dsos__find_by_longname_id()
                                    dso__get(dso)
                                  map__load() -> dso__loaded() =3D=3D true
  dso__delete_inlines_and_srclines()
                                  inlines__tree_find()  <-- use-after-free

Documenting and requiring the owning dsos->lock write lock for dso__shrink()
(matching dso__try_evict()), or gating full symbol deletion on an explicit
parameter or locked helper, would make the contract enforceable.

> +		if (dso__can_shrink_symbols(dso) && dso__has_symbols(dso) &&

[Severity: Low]
Does calling dso__has_symbols() here (and in dso__try_evict()) contradict
the documented promise not to block on symbols->lock?

dso__has_symbols() acquires symbols->lock with a blocking down_read() rather
than down_read_trylock().  Using a trylock helper (treating contention as
non-empty) or checking symbols->cnt =3D=3D 0 inside
symbols__try_delete_unannotated() under its existing down_write_trylock()
would keep both functions non-blocking.

> +		    !dso__has_annotated_inlines(dso) &&
> +		    symbols__try_delete_unannotated(dso__symbols(dso),
> +						    dso__delete_inlines_and_srclines, dso)) {
> +			dso__set_lazy_names(dso, DSO_LAZY_NAMES__NONE);
> +			atomic_store_explicit(&RC_CHK_ACCESS(dso)->loaded, false,
> +					      memory_order_release);
> +			freed++;

[Severity: Medium]
Should dso__shrink() also call dso__free_symsrc_filename(dso) here?

When dso__load() opens a container binary via dso__filename_with_chroot()
(/proc/<pid1>/root/...), it caches that path in dso->symsrc_filename only
when it is NULL.  If that process exits, dso__shrink() evicts the symbols,
and a later process maps and reloads the same DSO (updating dso->nsinfo in
map__new()), dso->symsrc_filename is left pointing to the dead
/proc/<pid1>/root/... path, breaking subsequent addr2line, libbfd, libdw,
and unwind lookups.

[ ... ]

> +	if (!mutex_trylock(&dso__data_open_lock))
> +		return false;
> +
> +	if (dso__data(dso)->fd < 0 &&
> +	    list_empty(&dso__data(dso)->open_entry) &&
> +	    mutex_trylock(dso__lock(dso))) {
> +		can_evict =3D !dso__has_symbols(dso) && !dso__has_annotated_inlines(ds=
o);
> +		mutex_unlock(dso__lock(dso));
> +	}
> +	mutex_unlock(&dso__data_open_lock);

[Severity: Low]
Does dso__try_evict() need to hold the global dso__data_open_lock across
dso__lock(dso), dso__has_symbols(), and dso__has_annotated_inlines()?

dso__has_annotated_inlines() -> inline_nodes__any_annotated() acquires the
global annotations_lock() and walks the full inline rbtree doing
hashmap__find(), which creates avoidable contention on dso__data_open_lock
with concurrent DSO opens and cache reads during dsos__shrink() sweeps.
Because refcnt =3D=3D 1 under write-held dsos->lock already prevents another
thread from opening the DSO, checking !dso__has_symbols() and
!dso__has_annotated_inlines() before taking dso__data_open_lock would avoid
bouncing the global mutex on non-evictable DSOs.

> diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
> index b92f7e54e9684..8dff6b05a3bd2 100644
> --- a/tools/perf/util/dso.h
> +++ b/tools/perf/util/dso.h
> @@ -372,7 +372,6 @@ DECLARE_RC_STRUCT(dso) {
>  	 */
>  	enum dso_binary_type	symtab_type:8;
>  	enum dso_binary_type	dbginfo_type:8;
> -	enum dso_space_type	kernel:2;
>  	enum dso_swap_type	needs_swap:2;
>  	bool			is_kmod:1;
>  	u8		 adjust_symbols:1;
> @@ -389,6 +388,7 @@ DECLARE_RC_STRUCT(dso) {
>  	_Atomic u8	 binary_type;
>  	_Atomic bool	 bintype_searched;
>  	_Atomic bool	 loaded;
> +	_Atomic u8	 kernel;
>  	/* Under the DSO lock. */
>  	enum dso_lazy_names lazy_names;
>  	u8		 rel;

[Severity: Low]
Should dso__new_id() in tools/perf/util/dso.c also be updated to initialize
dso->kernel with atomic_init(&dso->kernel, DSO_SPACE__USER)?

It currently still uses a plain assignment (dso->kernel =3D DSO_SPACE__USER=
),
which emits a sequentially-consistent atomic store on an _Atomic field,
unlike the sibling _Atomic fields (binary_type, bintype_searched, loaded)
right above it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182919.6021=
30-1-irogers@google.com?part=3D7
