Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585107;
	b=mbQJpPLfYcUCSwpbxZmh9ng1LEZPBXCC0vU5lOhqVjsNRUZkERfJDIxCb8gTTzmhkmkE
	 zRh8QYMwKRXvDWouoj8edk6DvnpKciiDkPSTpQKyqEuPmVJYSarymW8IgZThGqDqnhkmr
	 ZJ8dysxYfFH6IaXDEvykfVZkDqpu5bo2qi6936PNGa5mf7Lx4H6J9+BRMI78L3NIiQqIa
	 raFLQDhHqIgCiTzfybXOfvhW+t2MpURd+etpZMy9WCPTY0bSI2dL67uxwq5HVY+GNJ2It
	 0juxbP2DHigUpz9ijb1s05D/27jhW3jlHQVPmLDa7NHHYEzDIHIWYbmUlX1gijLqn9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585107;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Zgp0aLy9jNV7tr9KpKhKscTftzIoY13M+1vuz2NjTaQ=;
	b=TYeUPZXZECxWilCqquhCHl5pqZGwwrUVe8of3AK1GxjOKQvG43ymJNFmjNIJXd+Ug+Tg
	 Hg7iFIAZWC1RGVRCMnlxyjvDez0gPswhmRwwWZp5wZc2BEbKxZk34RAYjJzVc+GL99Slk
	 OIdQSDgIs3NKlwdRy0WQZTuLPdaratELJ7TPr86RdsU5vok2EMWbaqs3RJTPtaCf1czul
	 lfKSpyaHZ1KDgRm+1bwUD++nQGd23N6smRFjC7Makg+JCfupcdHaFoUZNRrN9N/Pxwpg7
	 aGMbWBHgi8HJRmeGYUE0JxL5uERz4HuZeaqLPTgwL9h3XW/3tTlgS/DiE8UZpKhqpWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwW4S8ED;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C24606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwW4S8ED
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A061C1F0092B;
	Sun,  6 Dec 2026 19:25:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585106;
	bh=Zgp0aLy9jNV7tr9KpKhKscTftzIoY13M+1vuz2NjTaQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UwW4S8EDDvQNytNzS59wxuG4Vyz4Hey6gZqrETejP27S5uFj1dtZ+41kyiz878AVN
	 L0vq/FfQ9hb1gkQO9UskdYSghPOU3m/HHt5qqjt/GTS5JC/UScF1edx2SstCVwMhrF
	 OvfJW98QnHOxF3TrC4NmJX4efhZQdXI0E5hDvN8VMALeAt1fFb0NtIDZ1nFVVgYSUx
	 e5ZeRgYM9OiBUpk0103QdGyPhz8HoxLt1NZNJ204Wu6n5DwkTIhkSdpuwfZjCkKy1a
	 RRI52AAFwiW1kGo/MXU+S5nqZsQ5T0TBvTbR73XASxaCQgymFINhCdWwUQ+sNp/okz
	 P4W3bGU690WRw==
Message-ID: <sashiko-outbox-252770@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 11/12] perf test symbols: Add session allocation
 wrapper and lock contention tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206190053.3584-12-irogers@google.com>
References: <20261206190053.3584-1-irogers@google.com>
 <20261206190053.3584-12-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:25:06 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf: bitfield data race in dso__try_evict() during shrink
  contention test
- [Medium] perf: e_machine deadlock test never reaches down_write() on
  table->lock
- [Low] perf: predictable /tmp path opened via libelf in
  test_session_alloc_shrink()
--

commit 2aef745673d5565b82787999ace30525c86447ac
Author: Ian Rogers <irogers@google.com>

perf test symbols: Add session allocation wrapper and lock contention tests

This commit adds test_session_alloc_shrink() to tools/perf/tests/symbols.c
to exercise session resolution helpers, perf_session allocation wrappers,
DSO eviction under multithreaded shrink contention, and
perf_session__e_machine() thread iteration.

> diff --git a/tools/perf/tests/symbols.c b/tools/perf/tests/symbols.c
> index 674d08fb7af91..9ed51b318097d 100644
> --- a/tools/perf/tests/symbols.c
> +++ b/tools/perf/tests/symbols.c
> @@ -320,6 +323,163 @@ static int test_dsos_shrink(void)

[ ... ]

> +	/*
> +	 * Stress concurrent unlocked perf_session__shrink() (acquiring
> +	 * dsos->lock and trylocking dso__data_open_lock and dso__lock())
> +	 * against a worker thread acquiring dso__data_open_lock and
> +	 * dso__lock() via dso__find_binary_type() and dso__named_symbols().
> +	 */
> +	dso =3D machine__findnew_dso(&session->machines.host, "/tmp/perf_test_c=
ontended_dso");

[Severity: Low]
Could using a predictable path under /tmp here expose the test to a TOCTOU
hang or untrusted file parsing on multi-user systems?

shrink_lock_race_worker() calls dso__find_binary_type(), which checks
stat() in __dso__get_filename() and then opens the path in
filename__has_section() without O_NONBLOCK before passing it to elf_begin()
while holding dso__data_open_lock and dso__lock(dso).  A local user can
pre-create a crafted file at /tmp/perf_test_contended_dso for libelf to
parse, or swap it for a FIFO between stat() and open() to hang the worker
thread and pthread_join() indefinitely.

Using a non-existent path inside a private mkdtemp() directory would avoid
both untrusted file parsing and FIFO hangs.

> +	if (!dso)
> +		goto out;
> +	{
> +		bool was_singlethreaded =3D perf_singlethreaded;
> +		struct shrink_lock_race_args race_args =3D {
> +			.dso =3D dso,
> +			.stop =3D false,
> +		};
> +		pthread_t worker;
> +
> +		perf_set_multithreaded();
> +		if (pthread_create(&worker, NULL, shrink_lock_race_worker, &race_args)=
 !=3D 0) {
> +			if (was_singlethreaded)
> +				perf_set_singlethreaded();
> +			dso__put(dso);
> +			goto out;
> +		}
> +		for (int i =3D 0; i < 200; i++) {
> +			struct dso *evict =3D machine__findnew_dso(&session->machines.host,
> +								 "/tmp/perf_test_evict_dso");
> +
> +			dso__put(evict);
> +			perf_session__shrink(session);
> +		}

[Severity: Medium]
Does this contention loop trigger a C11 bitfield data race in
dso__try_evict()?

DECLARE_RC_STRUCT(dso) packs binary_type, kernel, header_build_id, hit, and
bintype_searched into one contiguous bitfield sequence, with hit and
bintype_searched sharing the same byte.  While shrink_lock_race_worker()
updates bintype_searched and binary_type under dso__lock(dso),
perf_session__shrink() holds only dsos->lock and calls dso__try_evict() on
the contended DSO, which reads those bitfields locklessly before checking
the refcount:

tools/perf/util/dso.c:dso__try_evict() {
    ...
	if (!dso ||
	    dso__has_symbols(dso) ||
	    dso__header_build_id(dso) ||
	    dso__hit(dso) ||
	    dso__kernel(dso) ||
	    dso__is_vdso(dso) ||
	    refcount_read(dso__refcnt(dso)) !=3D 1)
		return false;
    ...
}

main thread                       shrink_lock_race_worker
perf_session__shrink()
  dsos__shrink()
    down_write(&dsos->lock)
                                  mutex_lock(dso__lock(dso))
                                  dso->bintype_searched =3D 0
    dso__try_evict(dso)
      dso__hit(dso)               <-- data race on shared bitfield byte

This causes ThreadSanitizer failures and undefined behavior on concurrent
shrink passes.  Checking refcount_read(dso__refcnt(dso)) !=3D 1 last also
forces dsos__shrink() to acquire symbols->lock in dso__has_symbols() and
run strcmp() in dso__is_vdso() for every live DSO.  Moving the refcount
check first under write-held dsos->lock and deferring the bitfield checks
until refcnt =3D=3D 1 or under mutex_trylock(dso__lock(dso)) would fix both.

[ ... ]

> +		perf_set_multithreaded();
> +		th =3D machine__findnew_thread(&session->machines.host, pid,
> +					     pid + THREADS__TABLE_SIZE);
> +		if (!th) {
> +			if (was_singlethreaded)
> +				perf_set_singlethreaded();
> +			goto out;
> +		}
> +		thread__put(th);
> +		e_machine =3D perf_session__e_machine(session, NULL);

[Severity: Medium]
Does this test actually exercise down_write(&table->lock) during
perf_session__e_machine()?

machine__findnew_thread() calls thread__init_maps(), which eagerly creates
the leader thread (pid, pid) in the same shard and caches it in
table->last_match.  Because thread__e_machine_endian() falls back to
EM_HOST, perf_session__e_machine() stops on the first thread visited: if
the hashmap visits the leader first, the non-leader is skipped, and even if
the non-leader is visited first, machine__find_thread() hits
table->last_match under down_read(&table->lock) and skips both
threads_table_entry__set_last_match() and machine__findnew_thread().

Under default builds (RWS_ERRORCHECK =3D=3D 0), nested down_read() does not
deadlock, so the test would silently pass even if threads__for_each_thread()
regressed to holding down_read(&table->lock) across its callback.  Removing
the pre-created leader thread from session->machines.host.threads before
calling perf_session__e_machine() would force thread__e_machine_endian() to
recreate it via machine__findnew_thread() and acquire
down_write(&table->lock).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206190053.3584=
-1-irogers@google.com?part=3D11
