Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293003;
	b=U08Mz99hmZyfKPTujgf966LAXV5KM97fEHzUWoOpwrIl1K/zBBm5Hvh5gBeM4D3iR7HU
	 LGaLv7aLoZffaumlcslE92J/uYEmpWzqEFLF/0q2MrhDMMo/FhJk5kSiMSIKWFV94JadR
	 P9EvDOM4GexIhMUjcPNTSuyPzftdkYCCcTVn0TVkpECqChiqOAeK3tMfvdwEhJ1URIEMq
	 7Yctir/rUa0FkZLNtMe2Jyby3VxDl9+fWIb0J67jiNAqLj6E/lP8PQeMJiNipyi+HSiUp
	 tTO0NfwxdnG0rXqvlX9ZN3TwIiuKm/6U73rPzeyo7KzxitqjMigkAkg7x4NkRIOc7kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293003;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q1jaIVDEiG8M46eH6q+RzuJjdSse4OLdRQ4vIsjkjzA=;
	b=T7tXw5RKGpsziP6teC8FPaDbaYFKYccwGkiRJEpLPVGzisdQHiAxVRo40s0pwsxWXc3N
	 h8fNSIiB5/fhycCG+N0ezq9j3dzMK/1GcBkd7x5qahSjdTe8opNOIj09gkkzLopEnNl8a
	 m42B4qeEdxDsr+Iyb6g0vxdqnHXR2bNTZoXdTdMhjW+58v6hEdY2YjnqP4dNlDPgx7y0I
	 sl9Vr7dogwKC1AQHpbS0K2n5nkafRUOaC9XS01U1J6oL12JIDwz04Ocw5fRWo4zCBA1pg
	 o1OG5R+PFPtl2OlZIuy4VNDFX0exALxVQ4ZAPvNyb4C9BW272NDInKshISFxOuwdyFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvU9DYa+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC5E606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 00:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvU9DYa+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBF8D1F00936;
	Tue, 15 Dec 2026 00:03:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293002;
	bh=q1jaIVDEiG8M46eH6q+RzuJjdSse4OLdRQ4vIsjkjzA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HvU9DYa+O9sFAtIUstMtaDwBT+kPRW/363nBUVzhlm9t4ZWnMZa6mPkh8tcpujBkU
	 BJqTZ0aZA5LBEKkUEfIrzK4/JdMQXvTV9C2cUfZcZVse3rxwwCBKTt/fDDS2RvqQAS
	 AghONXbm7NUxoyzJ1uVKZYkg2mxMW1l6ghHQ6/EVmak/2rwYyPGyi9mnKEnjCuEw2S
	 TNqJd+yHDcA5m/S9NPA2b2lBIXGrP7fBTn1twF7EH50tAM3GUQ5t7K55vScZTUXxHI
	 1cLzEAtkPkPQW7MO727P86ugoJuHfl5UZHPY3IbkBLGmV3zB75PrmAMUbDWrxJ99hD
	 vIKnmUaoAJDBQ==
Message-ID: <sashiko-outbox-269666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 02/16] perf env: Make lazy perf_env initialization
 thread-safe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214234747.2858617-3-irogers@google.com>
References: <20261214234747.2858617-1-irogers@google.com>
 <20261214234747.2858617-3-irogers@google.com>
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
Date: Tue, 15 Dec 2026 00:03:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] perf env: unnecessary env->lock in perf_env__e_machine_nocache()
- [Low] perf env: unlocked pmu_mappings updates and missing lock
  contract
- [Low] perf header: unlocked in-place e_flags update in
  process_e_machine()
- [Low] perf: stale e_machine returned on lock loss in
  perf_session__e_machine()
--

commit 8d9073348e6f25ff60d8ac5bc571a941375a375d
Author: Ian Rogers <irogers@google.com>

perf env: Make lazy perf_env initialization thread-safe

This commit guards lazy initialization of several struct perf_env fields
with env->lock, converts double-checked fields to C11 atomics with
acquire/release ordering, and initializes the cached host utsname with
DO_ONCE().

> diff --git a/tools/perf/util/env.c b/tools/perf/util/env.c
> index ce1f9ab2c40a9..bc426c48fb07e 100644
> --- a/tools/perf/util/env.c
> +++ b/tools/perf/util/env.c

[ ... ]

> @@ -544,7 +554,6 @@ int perf_env__read_pmu_mappings(struct perf_env *env)
>  		pr_debug("pmu mappings not available\n");
>  		return -ENOENT;
>  	}
> -	env->nr_pmu_mappings =3D pmu_num;
> =20
>  	if (strbuf_init(&sb, 128 * pmu_num) < 0)
>  		return -ENOMEM;
> @@ -558,6 +567,7 @@ int perf_env__read_pmu_mappings(struct perf_env *env)
>  	}
> =20
>  	env->pmu_mappings =3D strbuf_detach(&sb, NULL);
> +	env->nr_pmu_mappings =3D pmu_num;
> =20
>  	return 0;

[Severity: Low]
Should perf_env__read_pmu_mappings() be made static or annotated with
__must_hold(&env->lock)?  It remains exported in tools/perf/util/env.h
without taking env->lock or documenting the lock requirement, even though
its only in-tree callers are perf_env__nr_pmu_mappings() and
perf_env__pmu_mappings() under env->lock.

Also, process_pmu_mappings() in tools/perf/util/header.c still sets
env->nr_pmu_mappings before parsing finishes and frees/replaces
env->pmu_mappings without holding env->lock, missing the publish ordering
and locking added here.

[ ... ]

> @@ -881,18 +905,44 @@ uint16_t perf_env__e_machine_nocache(struct perf_en=
v *env, uint32_t *e_flags)
>  	return e_machine;
>  }
> =20
> +uint16_t perf_env__e_machine_nocache(struct perf_env *env, uint32_t *e_f=
lags)
> +{
> +	uint16_t e_machine;
> +
> +	if (!env)
> +		return __perf_env__e_machine_nocache(NULL, e_flags);
> +
> +	mutex_lock(&env->lock);
> +	e_machine =3D __perf_env__e_machine_nocache(env, e_flags);
> +	mutex_unlock(&env->lock);
> +
> +	return e_machine;
> +}
> +
>  uint16_t perf_env__e_machine(struct perf_env *env, uint32_t *e_flags)
>  {
>  	uint16_t e_machine;
>  	uint32_t local_e_flags =3D 0;
> =20
> -	if (env && env->e_machine !=3D EM_NONE) {
> +	if (!env)
> +		return __perf_env__e_machine_nocache(NULL, e_flags);
> +
> +	e_machine =3D atomic_load_explicit(&env->e_machine, memory_order_acquir=
e);
> +	if (e_machine !=3D EM_NONE) {
>  		if (e_flags)
>  			*e_flags =3D env->e_flags;
> +		return e_machine;
> +	}
> =20
> -		return env->e_machine;
> +	mutex_lock(&env->lock);
> +	e_machine =3D atomic_load_explicit(&env->e_machine, memory_order_relaxe=
d);
> +	if (e_machine !=3D EM_NONE) {
> +		if (e_flags)
> +			*e_flags =3D env->e_flags;
> +		mutex_unlock(&env->lock);
> +		return e_machine;
>  	}
> -	e_machine =3D perf_env__e_machine_nocache(env, &local_e_flags);
> +	e_machine =3D __perf_env__e_machine_nocache(env, &local_e_flags);
>  	/*
>  	 * Only cache the e_machine in perf_env if env->arch is not NULL.
>  	 * If env->arch is NULL, the e_machine is just a fallback to EM_HOST.
> @@ -900,10 +950,12 @@ uint16_t perf_env__e_machine(struct perf_env *env, =
uint32_t *e_flags)
>  	 * thread-based session e_machine scanning later in
>  	 * perf_session__e_machine().
>  	 */
> -	if (env && env->arch) {
> -		env->e_machine =3D e_machine;
> +	if (env->arch) {
>  		env->e_flags =3D local_e_flags;
> +		atomic_store_explicit(&env->e_machine, e_machine, memory_order_release=
);
>  	}
> +	mutex_unlock(&env->lock);

[Severity: Low]
Does perf_env__e_machine_nocache() need to take env->lock?
__perf_env__e_machine_nocache() only reads env->arch (never written under
env->lock), atomically loads env->kernel_is_64_bit, and calls uts_machine()
which is already synchronized via DO_ONCE().

Similarly, perf_env__e_machine() acquires env->lock on every call when
env->arch is NULL even though nothing is cached.  On live sessions such as
perf kvm stat live, perf_session__e_machine() falls back to
perf_env__e_machine_nocache(&session->header.env) on every sample.

Commit "perf env: Add host_env() singleton" avoids this for machine->env
callers via a host_env() fast path, but &session->header.env callers still
hit env->lock.  Dropping env->lock from perf_env__e_machine_nocache() and
returning locklessly when !env->arch in perf_env__e_machine() avoids this.

[ ... ]

> diff --git a/tools/perf/util/header.c b/tools/perf/util/header.c
> index 80fa9a896933a..ec07ea8b9b324 100644
> --- a/tools/perf/util/header.c
> +++ b/tools/perf/util/header.c
> @@ -3061,13 +3061,21 @@ static int process_arch(struct feat_fd *ff, void =
*data __maybe_unused)
> =20
>  static int process_e_machine(struct feat_fd *ff, void *data __maybe_unus=
ed)
>  {
> +	u32 e_machine;
>  	int ret;
> =20
> -	ret =3D do_read_u32(ff, &ff->ph->env.e_machine);
> +	ret =3D do_read_u32(ff, &e_machine);
>  	if (ret)
>  		return ret;
> +	if (e_machine > UINT16_MAX)
> +		return -EINVAL;
> =20
> -	return do_read_u32(ff, &ff->ph->env.e_flags);
> +	ret =3D do_read_u32(ff, &ff->ph->env.e_flags);
> +	if (ret)
> +		return ret;
> +
> +	atomic_store_explicit(&ff->ph->env.e_machine, e_machine, memory_order_r=
elease);
> +	return 0;
>  }

[Severity: Low]
Should process_e_machine() read e_flags into a local variable and update
env.e_flags and env.e_machine under ff->ph->env.lock?

perf_env__e_machine() loads env->e_machine with memory_order_relaxed under
env->lock before reading env->e_flags, so an unlocked release store here
does not synchronize-with that load on weakly-ordered architectures and
can pair the new e_machine with stale e_flags.

In addition, do_read_u32() reads and byte-swaps in place, so a failed read
or a duplicate HEADER_E_MACHINE record in pipe mode corrupts env.e_flags
in place and races with lockless readers in perf_env__e_machine() and
perf_session__e_machine().

> diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
> index 4d9450ef5df8e..4912acb6959e2 100644
> --- a/tools/perf/util/session.c
> +++ b/tools/perf/util/session.c

[ ... ]

> @@ -4254,8 +4264,14 @@ uint16_t perf_session__e_machine(struct perf_sessi=
on *session, uint32_t *e_flags
> =20
>  	if (args.e_machine !=3D EM_NONE) {
>  		if (env) {
> -			env->e_machine =3D args.e_machine;
> -			env->e_flags =3D args.e_flags;
> +			mutex_lock(&env->lock);
> +			if (atomic_load_explicit(&env->e_machine,
> +						 memory_order_relaxed) =3D=3D EM_NONE) {
> +				env->e_flags =3D args.e_flags;
> +				atomic_store_explicit(&env->e_machine, args.e_machine,
> +						      memory_order_release);
> +			}
> +			mutex_unlock(&env->lock);
>  		}
>  		if (e_flags)
>  			*e_flags =3D args.e_flags;

[Severity: Low]
When another thread has already cached a non-EM_NONE e_machine, should
perf_session__e_machine() adopt the winning env->e_machine and env->e_flags
under env->lock instead of returning its local args?

Unlike perf_env__e_machine(), the losing thread skips the store and still
returns args.e_machine and args.e_flags, which can transiently disagree
with the cached pair on a mixed 32/64-bit session or an architecture with
non-zero e_flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214234747.2858=
617-1-irogers@google.com?part=3D2
