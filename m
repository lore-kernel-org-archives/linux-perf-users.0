Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207455;
	b=t+8cpuigd3Rdmt8/7zAElmbfFxT4zBy+QRGpJMqDbP3NpTMwJVfrNssBxiv0o3fYvi9t
	 l2cXW7lgznDlRrLQr9QJ5SIC9036dV+FUvvO3eJWi73CAh6zeb1KAixdi9BqC0ddc+NhT
	 y1ue2Jx8ykl+zL5QZbJrcCvhm2ct2FVbPMEdb9tWqZMrdZg2xQ25AY3MiBgqqsVgPgGCp
	 OYo/qJhc3/7v8/D+1k2VrD1KBHYckBE6lSxHEhI7woMfhN6ek/k0kM/1Jxm6545jaCYa1
	 WMmF06BZHhcOxms6mMP+qJh1qk9jO22g6xExPGuHML8RXjcaVU+zHLfuNJnOZ0sJPWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207455;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vuXLoaNINQ//00V5UlN1iJ/Ix6PVY/5xO+UT4rE/DK4=;
	b=Yh3AbM9MHiWhqW7BeZJKmmgYd32y1bZ56+Ti2qP9t5EXYfWWuRgpQxHT1gxNX/avym9Q
	 Rq4gVobiMk0pz0AlAKv0UGuLeOtqZM2/7akJvzqx96bueN8yH93iOKADflhcZy5lmNszm
	 FsW16CONKQRWUcpcF48M5Q3CORjvie4yqH8t7o5R1HdHzQNVoju3fSCPvJVr6Uo8N8neU
	 wFokepQFM95dPNHFqvo/J72xwXOEnX8i4w1GeOgcOgrbpUeU4uNdZ4HvBalJ7SU0M9cce
	 STdl2M1pJ7WCbqUt0oHq49kYfOprDboaU6b1q5/hhE6tmpzayluXKBSAqbMg8b8OAsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zv7NjU4t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DB7606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 00:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zv7NjU4t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C5901F00936;
	Mon, 14 Dec 2026 00:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797207455;
	bh=vuXLoaNINQ//00V5UlN1iJ/Ix6PVY/5xO+UT4rE/DK4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zv7NjU4tFAhP1hnmHz6BcNoy59tOod/o29xw+Cei//NRocKSzvIjdNyceMziKpIJv
	 vztViaETlYss7efutqFUGCTFpfXHx6paqveCC6TDMx/4cy/iox5V7nLIaZGD4EAQYn
	 9OXVeVw1dxPHGZ7y6Lq9zis6NsQWhB4ampzfsutlyGWq/W2xT3VsqZDYiP1xCVh4PZ
	 fAmAUaG02yC93hL5L3Al0dCraPdxEOBoivKnO4lFRF2R43r0D9AZ8Lp6QRR+TtMFBI
	 Bn+nvfDW68d8/6Uvy8z+bECMVLUtFAOsZOzstX4ZL+WWDXrwVN4j6KEv+Ke5jtF1Zz
	 0okYzZqZuJ9vA==
Message-ID: <sashiko-outbox-267501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 11/26] perf dso: Maintain separate fd and cache per
 binary type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214000421.407395-12-namhyung@kernel.org>
References: <20261214000421.407395-1-namhyung@kernel.org>
 <20261214000421.407395-12-namhyung@kernel.org>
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
Date: Mon, 14 Dec 2026 00:17:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf dso: hot-path rwsem locking and list walk in
  dso__data_status()
- [Low] perf dso: redundant lock and list walk on error in
  data_read_write_offset()
- [Low] perf dso: repeated dso_data->lock acquisitions in
  __dso__data_get_fd()
--

commit 8d4914a65f9f36823b8ef3527dc74624ce7e86cd
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Maintain separate fd and cache per binary type

This commit moves the per-file fd, cache rb-tree, status, and file size
from struct dso_data into a list of struct dso_data_entry keyed by binary
type and protected by dso_data->lock.  It also adds a read fast path in
data_read_write_offset() and propagates allocation errors from
dso__data_set_file_size().

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index d3b2061f6e76d..44a569f224639 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c

[ ... ]

> @@ -999,64 +1081,101 @@ enum dso_binary_type dso__find_binary_type(struct=
 dso *dso)

[ ... ]

> +enum dso_data_status dso__data_status(struct dso *dso,
> +				      enum dso_binary_type type)
>  {
> -	enum dso_binary_type type;
> +	struct dso_data_entry *entry;
> +	enum dso_data_status status =3D DSO_DATA_STATUS_UNKNOWN;
> +
> +	down_read(&dso__data(dso)->lock);
> +	entry =3D dso_data__find_entry(dso, type);
> +	if (entry)
> +		status =3D entry->status;
> +	up_read(&dso__data(dso)->lock);
> +
> +	return status;
> +}

[Severity: Medium]
Does taking dso_data->lock and walking dso_data->entries in
dso__data_status() regress hot trace-decoding paths?

Previously this was a single unlocked load of dso->data.status.  Now
intel_pt_walk_next_insn() hits two out-of-line rwsem calls and a list
walk on every basic-block walk before intel_pt_cache_lookup(), penalizing
even decoded-instruction cache hits.

Callers such as thread__memcpy() and __cs_etm__mem_access() also call
dso__data_status() right before dso__data_read_offset(), incurring two
down_read()/up_read() cycles and two list walks per read instead of a
single read-lock fast path.

> +
> +static bool __dso__data_get_fd(struct dso *dso, struct machine *machine,
> +			       enum dso_binary_type type, int *fd)
> +	__cond_acquires(true, &dso__data_open_lock)
> +{
> +	struct dso_data_entry *entry;
> +	enum dso_data_status status;
> =20
>  	*fd =3D -1;
> -	if (dso__data(dso)->status =3D=3D DSO_DATA_STATUS_ERROR)
> +	if (dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR)
>  		return false;
> =20
> -	type =3D dso__find_binary_type(dso);
> -
>  	mutex_lock(&dso__data_open_lock);
> =20
> -	try_to_open_dso(dso, machine, type);
> +	entry =3D dso_data__get_entry(dso, type);
> +	if (!entry)
> +		goto out_unlock;
> +
> +	down_read(&dso__data(dso)->lock);
> +	status =3D entry->status;
> +	up_read(&dso__data(dso)->lock);
> +	if (status =3D=3D DSO_DATA_STATUS_ERROR)
> +		goto out_unlock;

[Severity: Low]
Can __dso__data_get_fd() avoid acquiring dso_data->lock three times?

On a cached-fd hit, it takes down_read() in dso__data_status(), again in
dso_data__get_entry(), and a third time right after to read
entry->status.  The last two rwsem cycles happen while holding the global
dso__data_open_lock mutex, extending contention on paths like
__libunwind__find_proc_info() in multithreaded perf top.

Returning the status alongside the entry from dso_data__get_entry() (or
checking it under the same lock acquisition) would drop the extra lock
cycles.

[ ... ]

> @@ -1425,28 +1637,76 @@ void dso__data_set_file_size(struct dso *dso, enu=
m dso_binary_type type __maybe_

[ ... ]

>  static ssize_t data_read_write_offset(struct dso *dso, struct machine *m=
achine,
>  				      enum dso_binary_type type, u64 offset,
>  				      u8 *data, ssize_t size, bool out)
>  {
> -	if (__dso__data_file_size(dso, machine, type))
> +	struct dso_data_entry *entry;
> +	u64 fsize;
> +
> +	if (out && size) {
> +		struct dso_cache *cache;
> +		ssize_t r =3D 0, ret;
> +
> +		down_read(&dso__data(dso)->lock);
> +		entry =3D dso_data__find_entry(dso, type);
> +		if (entry && entry->status !=3D DSO_DATA_STATUS_ERROR &&
> +		    entry->file_size) {

[ ... ]

> +		}
> +		up_read(&dso__data(dso)->lock);
> +	}
> +
> +	if (__dso__data_file_size(dso, machine, type, &entry, &fsize))
>  		return -1;

[Severity: Low]
Can this fast path return -1 directly when entry->status is
DSO_DATA_STATUS_ERROR?

Right now it drops dso_data->lock and falls through to
__dso__data_file_size(), which immediately takes down_read() and walks
dso_data->entries a second time just to see DSO_DATA_STATUS_ERROR and
return -1.  Callers like access_dso_mem() in unwind-libdw.c call
dso__data_read_addr() without pre-checking dso__data_status(), so they
hit this double-lock path on unreadable or anonymous mappings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214000421.4073=
95-1-namhyung@kernel.org?part=3D11
