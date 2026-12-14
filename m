Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273744;
	b=i5btWSH4SjzWGtQOJsWHGAkjGnIwrlflygGa4V5P56mHXaODWrGd9jQ0UrjeFLPA/e2C
	 q7fa7dsh0VNpv6M18R+Zlu6rR874svNAIlxWinCeWE5lOQdhE6l8ngwHuuU3WAusUhv8A
	 +Bo3WKFxYkyBJSEh8dxBtavUo+59EV3BnLSN2yaJ0RaMCKw2EO7zPvSp+T2ojIKOkCxCI
	 yoM2dkGtC0ZaXht20TDtktadE4ipe0Sm1oDfUFhiKyBbaj+kD7X/Pz5uso3kJZmKiGOsp
	 WAVOxYVg2Z1jZ9YD70ElwsAw33qRR2fLLUyKPzFw9TkdjRivXorXEw6C+AcdcNqG7lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273744;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YDplu6idbprde7Xq5P/IZbTRgLSdTds5svQKOv00onk=;
	b=Nrk84hMBtda+Qn7O0lFuVE+GCK7fAPKkt7DssmXw89EMkYewOyCf8RsIRRhd+cQUVCiv
	 Q5nduBGTDUpDxIl70zrboj+Kvcj+jB9rpkskT0yB0vuy8gfWzgKVads8o3CR4MilBRWGp
	 RD/o/QxLBVBBHhskROFXt0CDwnMbg1+GCbACWJmmsdRwC54SQT4qUO68yl68xGmOn4Ic/
	 VSiTmkHIOBLyDdnbfo62FtqJVQrk7JbQVBE3HizGKo2PEyQIRx8Vyw+thA0ElXxTL7Dmh
	 XmxrY1zwSQWM68ZbdGP8dwzvdUy1CJcMQeoMNTEoTgwJsduHGyM4+Z6ub8ioF8TPFAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chTmcgzz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1207606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chTmcgzz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 493BC1F01564;
	Mon, 14 Dec 2026 18:42:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273744;
	bh=YDplu6idbprde7Xq5P/IZbTRgLSdTds5svQKOv00onk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=chTmcgzzNzFaKL0QXFneHGtwyl2uKdbt/TcYArYCNgj6sdxlCYYmRCyD9TWIszCU8
	 fU/vALBxci7aCvmEzb/QlGkktpAhB2UkbsmV7MBMVy+a8OFmNPkc+m0+hm3jD2iSSG
	 HArLYYzIsd+xmVst5BbLAsuL9umrkX+NbsXWRAKHQU8fFCnAJ8qSCJm0cuZXvVXKwV
	 piKGDewOpEujB9N3j6lIrJmQfPnCBEA9PvKjpvxjuFLGY0LsMKnmbvL5zlkU5kM3st
	 0bkY5PPCRIOWY+npMtmIZL4+g9+xP8EbojG+O0OPU5xaKMcA4ch60/5JcXTDXVQ8Kh
	 g95BizcbmyZkA==
Message-ID: <sashiko-outbox-269277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 08/15] perf session: Add dsos, machine, and
 perf_session shrinking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214182919.602130-9-irogers@google.com>
References: <20261214182919.602130-1-irogers@google.com>
 <20261214182919.602130-9-irogers@google.com>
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
Date: Mon, 14 Dec 2026 18:42:23 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] perf: dsos__shrink() holds write lock across blocking DSO
  teardown
- [Low] perf: dsos__shrink() any_removed gate blocks retrying failed
  realloc()
- [Low] perf: dsos__shrink() shrinks dsos array to exact size without
  hysteresis
- [Low] perf tools: bare __GLIBC__ guard around malloc_trim() breaks
  uClibc builds
- [Low] perf tools: machine__shrink()/machines__shrink() trim heap when
  freed is 0
- [Low] perf tools: missing locking docs on machine__shrink() and
  machines__shrink()
--

commit 053f09778ac6545fbfb0333fe1601a83a876b43e
Author: Ian Rogers <irogers@google.com>

perf session: Add dsos, machine, and perf_session shrinking

This patch adds dsos__shrink(), machine__shrink(), machines__shrink(), and
perf_session__shrink() to reclaim unreferenced DSO caches, symbols, and
evicted DSOs across host and guest machines, calling malloc_trim(0) on glibc
after shrinking.

> diff --git a/tools/perf/util/dsos.c b/tools/perf/util/dsos.c
> index e095eb59ae7b2..5f49e581be217 100644
> --- a/tools/perf/util/dsos.c
> +++ b/tools/perf/util/dsos.c
> @@ -542,3 +542,44 @@ int dsos__for_each_dso(struct dsos *dsos, int (*cb)(=
struct dso *dso, void *data)
>  	up_read(&dsos->lock);
>  	return err;
>  }
> +
> +size_t dsos__shrink(struct dsos *dsos)
> +{
> +	unsigned int write_idx =3D 0;
> +	size_t freed =3D 0;
> +	bool any_removed =3D false;
> +
> +	down_write(&dsos->lock);
> +
> +	for (unsigned int read_idx =3D 0; read_idx < dsos->cnt; read_idx++) {
> +		struct dso *dso =3D dsos->dsos[read_idx];
> +
> +		freed +=3D dso__shrink(dso);
> +
> +		if (dso__try_evict(dso)) {
> +			any_removed =3D true;
> +			freed++;
> +			continue;
> +		}
> +		dsos->dsos[write_idx++] =3D dso;
> +	}

[Severity: Medium]
Does holding dsos->lock for write across the entire DSO teardown loop stall
concurrent threads in multithreaded perf sessions?

For each DSO, dso__shrink() can invoke dso__free_a2l() ->
addr2line_subprocess_cleanup() -> finish_command(), which blocks in waitpid=
()
while both dsos->lock (write) and dso__lock(dso) are held; dso__try_evict()
also runs full __dso__delete() under the write lock.  In multithreaded modes
like perf top, this blocks concurrent MMAP processing and symbol resolution
threads, risking PERF_RECORD_LOST drops and UI freezes, and machines__shrin=
k()
further holds machines->lock for read across all guest dsos__shrink() passe=
s.

Detaching subprocess handles and evicted DSOs under the lock and freeing th=
em
after up_write(&dsos->lock) would avoid blocking while the write lock is he=
ld.

> +
> +	dsos->cnt =3D write_idx;
> +	if (any_removed) {

[Severity: Low]
Does the any_removed guard prevent subsequent dsos__shrink() calls from
shrinking dsos->dsos if an earlier realloc() returned NULL under memory
pressure?

When realloc() fails, dsos->cnt drops to write_idx while dsos->allocated ke=
eps
its old capacity, so later shrink passes that evict no further DSOs skip the
shrink block and retain the oversized array.  Removing the any_removed gate
(and checking dsos->allocated > 0 when write_idx =3D=3D 0, like symbols__sh=
rink()
does) allows later passes to recover.

> +		if (write_idx =3D=3D 0) {
> +			zfree(&dsos->dsos);
> +			dsos->allocated =3D 0;
> +			dsos->sorted =3D true;
> +		} else if (write_idx < dsos->allocated / 2) {
> +			struct dso **shrunk =3D realloc(dsos->dsos,
> +						      write_idx * sizeof(struct dso *));
> +			if (shrunk) {
> +				dsos->dsos =3D shrunk;
> +				dsos->allocated =3D write_idx;
> +			}
> +		}
> +	}

[Severity: Low]
Can shrinking dsos->dsos to exact write_idx at allocated / 2 cause resize
thrashing on the very next insertion?

This leaves dsos->cnt =3D=3D dsos->allocated with zero headroom, so the next
__dsos__add() immediately reallocates to 2x capacity under dsos->lock; near
half capacity, alternating evictions and insertions repeatedly copy the arr=
ay.
Adding hysteresis, such as shrinking only when write_idx <=3D dsos->allocat=
ed /
4 down to dsos->allocated / 2, avoids this oscillation.

[ ... ]

> diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
> index 5fbc5941a2bcd..50667f110d9f2 100644
> --- a/tools/perf/util/machine.c
> +++ b/tools/perf/util/machine.c
> @@ -2,6 +2,9 @@
>  #include <dirent.h>
>  #include <errno.h>
>  #include <inttypes.h>
> +#ifdef __GLIBC__
> +#include <malloc.h>
> +#endif

[Severity: Low]
Will the bare __GLIBC__ guard around <malloc.h> and the malloc_trim(0) calls
in machine__shrink() and machines__shrink() break uClibc builds?

uClibc headers also define __GLIBC__, but uClibc does not provide
malloc_trim() under its MALLOC or MALLOC_SIMPLE allocator configurations.
Guarding these with #if defined(__GLIBC__) && !defined(__UCLIBC__) matches
tools/include/linux/string.h.

[ ... ]

> @@ -3448,3 +3451,43 @@ int machine__hit_all_dsos(struct machine *machine)
>  {
>  	return dsos__hit_all(&machine->dsos);
>  }
> +
> +size_t machine__shrink(struct machine *machine)
> +{
> +	size_t freed;
> +
> +	if (!machine)
> +		return 0;
> +
> +	freed =3D dsos__shrink(&machine->dsos);
> +#ifdef __GLIBC__
> +	malloc_trim(0);
> +#endif
> +	return freed;
> +}
> +
> +size_t machines__shrink(struct machines *machines)
> +{
> +	struct rb_node *nd;
> +	size_t freed;
> +
> +	if (!machines)
> +		return 0;
> +
> +	freed =3D dsos__shrink(&machines->host.dsos);
> +
> +	if (down_read_trylock(&machines->lock)) {
> +		for (nd =3D rb_first_cached(&machines->guests); nd; nd =3D rb_next(nd)=
) {
> +			struct machine *pos =3D rb_entry(nd, struct machine, rb_node);
> +
> +			freed +=3D dsos__shrink(&pos->dsos);
> +		}
> +		up_read(&machines->lock);
> +	}
> +
> +#ifdef __GLIBC__
> +	malloc_trim(0);
> +#endif
> +
> +	return freed;
> +}

[Severity: Low]
Should machine__shrink() and machines__shrink() gate malloc_trim(0) on
if (freed)?

dso__shrink() explicitly excludes cached fd closes from its return count so
callers only trim or retry when heap memory was actually reclaimed.  Calling
malloc_trim(0) unconditionally when freed is 0 incurs global glibc arena lo=
ck
contention and heap scanning on every no-op shrink.

> diff --git a/tools/perf/util/machine.h b/tools/perf/util/machine.h
> index 67d517742fb6b..b42c363723c9b 100644
> --- a/tools/perf/util/machine.h
> +++ b/tools/perf/util/machine.h
> @@ -339,4 +339,7 @@ int machine__resolve(struct machine *machine, struct =
addr_location *al,
> =20
>  int machine__hit_all_dsos(struct machine *machine);
> =20
> +size_t machine__shrink(struct machine *machine);
> +size_t machines__shrink(struct machines *machines);
> +
>  #endif /* __PERF_MACHINE_H */

[Severity: Low]
Should machine__shrink() and machines__shrink() document their locking
preconditions and return value here, matching perf_session__shrink() in
tools/perf/util/session.h?

Both helpers share the same non-obvious lock exclusions (machines->lock for
write, dsos->lock, dso__lock(), dso__cache_lock(), and symbols->lock) and
down_read_trylock(&machines->lock) behavior.  Similarly, the comment on
dsos__shrink() in tools/perf/util/dsos.h only mentions dsos->lock and omits
the dso__lock(), dso__cache_lock(), and symbols->lock exclusions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182919.6021=
30-1-irogers@google.com?part=3D8
