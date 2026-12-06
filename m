Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598715;
	b=m/cZwIZu/90EDNELD1UQ1ChjyVp7VpMApzVks+ykq053wP98tkK/odj/3nK+AD2vEkhv
	 JwrkV4zkXvYoJPW9CUDSBa9CHPi35yWCrvnpYnVBxJmFAvE8XTT39IQpKr5B0P2k2YSB9
	 HycQZsTeHmAooGZpFyjovpvXQIavPxHfOUgxu95OpAzGnfJ5BuyHzXRjci8fNHTN9uYrp
	 GS19qORtjfkiCZGcuFXMDwWVbRqvcBsktc9jHcfECoj2Hy4IcO0IVmoUMby6d+KNjHUYL
	 9XNh4L4HSJMkPHEfJg4bwUZ7riUdSeyoJmRsD7Ii94RLJqHVgrJZ/rYWVFSuZR4zd/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598715;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=zW9a/Xhza4EQnpGiExQ5RNIs7vu6DetUeZnaytoM538=;
	b=LxFEPMT//whQkuBRrJbVW9Q4v+M3dXE5bP8iNiQ711cdQozqbQ1CBgkQZZSE/eNrAfTT
	 gYwLfyXvFDStknP0AgCx/4ru7sdt2OiuHCbYfwWEIljYGp9e4R834/C5z2m/8F01pqH3p
	 XTZfIGjHFn65eNQyZOX/cEmul1p8XKSG02+ETbD2bUK1PJX+Ey09i1ffcUJ//9A2W5T3n
	 TonK+I7NBfWV+RnydhYxsAxL68jyNGukUbv48HCwwk685TL3A7o00EmyFdGNH9vqXYI2P
	 wr3IQ55BTK7C2wq7A9Hd7/q2f6gMIpDJlqk4Ksadb3g8r7ix3dC8pN7O+8UqNoFgdgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/SdiwRH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B403A606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 23:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/SdiwRH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ECC01F0093B;
	Sun,  6 Dec 2026 23:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598715;
	bh=zW9a/Xhza4EQnpGiExQ5RNIs7vu6DetUeZnaytoM538=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l/SdiwRHeNHxFNiHAjjTXoahuTQUtZhQxVTvgbUkvOxt2/ms09kgF0fdGQCR1IOtM
	 /x/79u642z+8UnuwPSHCIQa3kmOlSE8/A9mXEQTiM9Oqif9yqLnwXA5vRWCGm+4gjv
	 MJ1jqaENyjqwc7OxTCtrzlZRtN+opiKe5tz8Wm558tIAQHMN9WNHiDO/I8SmPyIeMQ
	 sux2IyQ4ILhUnJ6CrurAiczb/qCAdkOD9HkezEyCjme9Pb8QbKoaGO2jNtu0THtAdq
	 fHr/D+pLAbeA0RdI2euSbJc/PbI1EWCqdJUem/Phpy+f72KqW4wGWKQDmmG5bOFwJQ
	 6URQtzAPU4swQ==
Message-ID: <sashiko-outbox-253003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 01/21] perf dso: Find binary type before checking
 status
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206224731.3306351-2-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <20261206224731.3306351-2-namhyung@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:11:55 +0000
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
- [Medium] perf: dso__find_binary_type() before map__load() prematurely
  latches bintype
- [Medium] perf dso: dso__find_binary_type() adds mutex locking to hot
  decode paths
- [Low] perf dso: unconditional dso__find_binary_type() adds hot-path
  mutex overhead
--

commit 118196e2f408a876fafe3ff051b3efb369c747c7
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Find binary type before checking status

This commit adds dso__find_binary_type() calls before checking the DSO
data error status in grab_bb(), __cs_etm__mem_access(),
intel_pt_walk_next_insn(), and thread__memcpy().

> diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
> index 88aaf9cfd132a..232dbe5325200 100644
> --- a/tools/perf/builtin-script.c
> +++ b/tools/perf/builtin-script.c
> @@ -1220,6 +1220,7 @@ static int grab_bb(u8 *buffer, u64 start, u64 end,
>  		pr_debug("\tcannot resolve %" PRIx64 "-%" PRIx64 "\n", start, end);
>  		goto out;
>  	}
> +	dso__find_binary_type(dso);
>  	if (dso__data(dso)->status =3D=3D DSO_DATA_STATUS_ERROR) {
>  		pr_debug("\tcannot resolve %" PRIx64 "-%" PRIx64 "\n", start, end);
>  		goto out;

[Severity: Medium]
Does calling dso__find_binary_type() before map__load() prematurely latch
bintype_searched for unloaded DSOs?

In grab_bb(), __cs_etm__mem_access(), intel_pt_walk_next_insn(), and
thread__memcpy(), thread__find_map() leaves user-space maps unloaded, so
dso__symtab_type(dso) is still DSO_BINARY_TYPE__NOT_FOUND and missing
build-ids have not been read by dso__load() yet.

dso__find_binary_type_locked() searches using dso__symtab_type(dso) and
build-ids, then sets bintype_searched permanently.  If a DSO's .text is
only reachable via dso__symtab_type(dso) or a build-id read in dso__load(),
later dso__data_read_offset() calls fail with DSO_DATA_STATUS_ERROR.

Unloaded kernel DSOs (with symbol_conf.lazy_load_kernel_maps) and
perf-PID.map JIT DSOs also miss their early returns in
dso__find_binary_type_locked() before map__load().  Moving the call after
map__load() or clearing bintype_searched in dso__load() would avoid this.

> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
> index a75b550f12677..1cb4b6e31120c 100644
> --- a/tools/perf/util/cs-etm.c
> +++ b/tools/perf/util/cs-etm.c
> @@ -1197,6 +1197,7 @@ static u32 __cs_etm__mem_access(struct cs_etm_queue=
 *etmq,
>  	if (!dso)
>  		goto out;
> =20
> +	dso__find_binary_type(dso);
>  	if (dso__data(dso)->status =3D=3D DSO_DATA_STATUS_ERROR &&
>  	    dso__data_status_seen(dso, DSO_DATA_STATUS_SEEN_ITRACE))
>  		goto out;

[Severity: Medium]
Does this add unconditional dso__data_open_lock and dso__lock(dso)
acquisitions to hot trace-decoding paths?

dso__find_binary_type() acquires global dso__data_open_lock and per-DSO
dso__lock(dso) before checking dso__bintype_searched(dso).  Unlike rwsem
down_read(), mutex_lock() always calls pthread_mutex_lock() (with
PTHREAD_MUTEX_ERRORCHECK in default builds) even when perf_singlethreaded
is true.

Calling it unconditionally in __cs_etm__mem_access(), grab_bb(),
intel_pt_walk_next_insn(), and thread__memcpy() puts two mutex round-trips
ahead of the DSO_DATA_STATUS_ERROR exit and the lockless DSO and
instruction caches.  A lockless bintype_searched check would avoid this.

> diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
> index 9b7d315ca391f..49bba0d59bed6 100644
> --- a/tools/perf/util/intel-pt.c
> +++ b/tools/perf/util/intel-pt.c
> @@ -822,6 +822,7 @@ static int intel_pt_walk_next_insn(struct intel_pt_in=
sn *intel_pt_insn,
>  			goto out_ret;
>  		}
>  		dso =3D map__dso(al.map);
> +		dso__find_binary_type(dso);
> =20
>  		if (dso__data(dso)->status =3D=3D DSO_DATA_STATUS_ERROR &&
>  		    dso__data_status_seen(dso, DSO_DATA_STATUS_SEEN_ITRACE)) {

[Severity: Low]
Can intel_pt_walk_next_insn() avoid calling dso__find_binary_type() on
every intel_pt_cache_lookup() hit?

Because dso__find_binary_type() sits at the top of the loop ahead of
intel_pt_cache_lookup(), every cached Intel PT basic-block walk pays two
pthread_mutex_lock()/pthread_mutex_unlock() pairs for dso__data_open_lock
and dso__lock(dso).

Commit "perf dso: Reuse resolved binary_type in unwind and intel-pt" later
in this series removes dso__find_binary_type() from intel_pt_cache_size()
for this reason, but leaves this per-block call.  Checking
dso__auxtrace_cache(dso) first would keep cache hits lockless.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206224731.3306=
351-1-namhyung@kernel.org?part=3D1
