Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598346;
	b=DQoK4P9DLSf5+qhniuH0mCrZznklpiLM4IjJ6ZrF3JwnaEiAQWtjojBRGaki+ULhZ5OQ
	 1yjsjoxvEWFjPnaPoOC49+bMiIytqNIEXe15SXpmKjOCJBOWf2Iw3Y5E+OW+2NoocUEHB
	 AJF562lIEvolSHpSE5qIIUjxbKme/v7vw6sTjV3eYMZUhYm0ScI1U9JyJrQbZfRvAFYVK
	 K5R8yJUyIYvLwlTGI2T5Aqfddq8M7gVvs26ZGimPhLbhMwXrE6V5gSjxsXnOjjAg6lkl6
	 O//4P3jk1qwbCqE7680VbSiONQr/OBY11nXUDVciJJRrUwKPxg+SuIy5A+6dhFHCpWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598346;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lC2rmJCW3055+keVxLUPOx/bBQRe87rXUAT3/OGWnbI=;
	b=q+gfmmuJPEiVxXveyNuJktc5GYhTOBZJZPTwfA9LIOh6IDg1a/bLWOxLLRvDuzdogixp
	 cYPGSxQTcyWpw6qqig/8xR7Vv8fFuMfL4BbGyM/oVflg8ik9izb732QDUBgvnczza1YT1
	 WJ1oiAWzTuLxx6vxTKM2Y7KJhrsPG2QMkvtOGtLS0+/u7iUFXIN8YkiFsfXpkA3wmAwSl
	 y9h6nPwwhTJ0QDy5VM0moC1XhUka59sHrsAFCAwfLjcQHlW1N84Wqqpd87uuDU4iClBvp
	 BVivNmoymu5RoMW0Bfze1Kbvbz3mpBtFdf5EJupwU5/6mIZ1M6fDnPN/ZefnLHYuTlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbdv27sY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB3A60A382F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 23:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbdv27sY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C0AD1F00A07;
	Sun,  6 Dec 2026 23:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598346;
	bh=lC2rmJCW3055+keVxLUPOx/bBQRe87rXUAT3/OGWnbI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hbdv27sY+uRDUOLjGH3D67Q4L3ymezF6wuBnwt+zWb5xxjeEX2xc+ttmi3X+lJ/0Q
	 PcVKkFB5o/PV12mFXT5XgVhNx1BPfunTCStDIpTzbaa5IJ3ldlRIhiALVOifRK+lLj
	 ivNpLnG645kTaw9RmChyB9GkrYx2fAiglP41DolxgdRBa+RN//jnLDIjJhejVSq3mM
	 nUJ2UIBnIbbahzRVwl+ny9vfiSjtT+I7vHWOGkJ83IqsjUi2M+C+iNjkKaewq5QNUf
	 Ynsmf4C/CQQrc/78Srd+RjYT2YyPSrMbSXP/loO7N3Ho955KsF+MTK2YvWwq9BQfQE
	 rJJPOG1T8i3NQ==
Message-ID: <sashiko-outbox-252996@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 08/21] perf dso: Maintain separate fd and cache per
 binary type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206224731.3306351-9-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <20261206224731.3306351-9-namhyung@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:05:45 +0000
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
- [Medium] perf dso: open_dso() can self-evict new fd and latch
  DSO_DATA_STATUS_ERROR
- [Medium] perf dso: 64-bit __atomic ops on file_size break 32-bit perf
  link
- [Medium] perf dso: repeated dso__lock() mutex locks on cached data
  fast paths
- [Low] perf dso: __dso__data_file_size() bypasses DSO_DATA_STATUS_ERROR
- [Low] perf dso: stale @type kernel-doc parameter in open_dso() comment
--

commit 9dc007da87dae3e4ebaa3dc5c2d68c6c0d8ce4a8
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Maintain separate fd and cache per binary type

This commit moves the per-file fd, cache rb-tree, status, and file_size
out of struct dso_data into a list of struct dso_data_entry keyed by
enum dso_binary_type, allowing a single DSO to keep separate open files
and data caches for different binary types.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index ab82d8e26e9df..5796ee3a0bcfc 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c

[ ... ]

> @@ -723,44 +768,57 @@ static void check_data_close(void);
>   * list/count of open DSO objects.
>   */
>  static int open_dso(struct dso *dso, struct machine *machine,
> -		    enum dso_binary_type type)
> +		    struct dso_data_entry *entry)
>  	__must_hold(&dso__data_open_lock)

[Severity: Low]
The kernel-doc comment directly above open_dso() still documents @type
instead of @entry.

[ ... ]

>  	if (fd >=3D 0) {
> +		entry->fd =3D fd;
>  		dso__list_add(dso);
>  		/*
>  		 * Check if we crossed the allowed number
>  		 * of opened DSOs and close one if needed.
>  		 */
>  		check_data_close();
> +		return entry->fd;
>  	}

[Severity: Medium]
Can check_data_close() close the fd that open_dso() just opened and
cause entry->status to latch DSO_DATA_STATUS_ERROR?

When dso is the only entry on dso__data_open and dso__data_open_cnt
reaches fd_limit (for example, when fd_limit is 1, or when one DSO opens
a second binary type with fd_limit =3D=3D 2), may_cache_fd() returns false
and close_first_dso() evicts dso itself.  close_data_fd() then closes
every entry on dso including the newly assigned entry->fd and resets it
to -1.

open_dso() returns that -1 to try_to_open_dso(), which permanently
records DSO_DATA_STATUS_ERROR on the entry and breaks all subsequent
data access for it.  Evicting older entries before assigning entry->fd
(or skipping the entry being opened) would avoid self-eviction.

[ ... ]

> -static void close_data_fd(struct dso_data *dso_data) __must_hold(&dso__d=
ata_open_lock)
> +static void close_entry_fd(struct dso_data_entry *entry) __must_hold(&ds=
o__data_open_lock)
>  {
> -	if (dso_data->fd >=3D 0) {
> -		close(dso_data->fd);
> -		dso_data->fd =3D -1;
> -		dso_data->file_size =3D 0;
> -		dso__list_del(dso_data);
> +	if (entry->fd >=3D 0) {
> +		close(entry->fd);
> +		entry->fd =3D -1;
> +		__atomic_store_n(&entry->file_size, 0, __ATOMIC_RELAXED);
> +		WARN_ONCE(dso__data_open_cnt <=3D 0,
> +			  "DSO data fd counter out of bounds.");
> +		dso__data_open_cnt--;
>  	}
>  }

[Severity: Medium]
Will these 64-bit __atomic_load_n() and __atomic_store_n() calls on u64
entry->file_size break linking perf on 32-bit targets?

On 32-bit architectures without native lock-free 64-bit atomics (such as
32-bit PowerPC, MIPS32, or RISC-V32), GCC lowers 8-byte atomic accesses
to external __atomic_load_8 and __atomic_store_8 helpers.  tools/perf
does not link against -latomic, so these calls in close_entry_fd(),
bpf_size(), file_size(), __dso__data_file_size(), and
dso__data_set_file_size() will fail to link.

Synchronizing entry->file_size under a single lock such as
dso__lock(dso) instead of 64-bit atomics would avoid the dependency on
libatomic.

[ ... ]

> @@ -989,64 +1047,92 @@ enum dso_binary_type dso__find_binary_type(struct =
dso *dso)

[ ... ]

> +enum dso_data_status dso__data_status(struct dso *dso,
> +				      enum dso_binary_type type)
> +{
> +	struct dso_data_entry *entry;
> +	enum dso_data_status status =3D DSO_DATA_STATUS_UNKNOWN;
> +
> +	mutex_lock(dso__lock(dso));
> +	entry =3D dso_data__find_entry(dso, type);
> +	if (entry)
> +		status =3D __atomic_load_n(&entry->status, __ATOMIC_RELAXED);
> +	mutex_unlock(dso__lock(dso));
> +
> +	return status;
> +}

[Severity: Medium]
Does taking dso__lock(dso) in dso__data_status(), __dso__data_file_size(),
and __dso_cache__find() add significant lock overhead on hot cached-read
paths?

Previously, status checks, cached file_size lookups, and cache hits took
no locks.  Now each cached dso__data_read_offset() locks dso__lock(dso)
twice (in __dso__data_file_size() and __dso_cache__find()), and hot
paths like intel_pt_walk_next_insn() also call dso__data_status().

Unlike rw_semaphore, mutex_lock() runs pthread_mutex_lock() even when
perf_singlethreaded is true, and an exclusive mutex serializes concurrent
readers in perf top.  Using a dedicated rw_semaphore across both the
entry lookup and cache search would avoid both overheads.

[ ... ]

> @@ -1382,24 +1518,47 @@ static int file_size(struct dso *dso, struct mach=
ine *machine,
>  static int __dso__data_file_size(struct dso *dso, struct machine *machin=
e,
> -				 enum dso_binary_type type)
> +				 enum dso_binary_type type,
> +				 struct dso_data_entry **entry_out,
> +				 u64 *size_out)
>  {
> -	if (dso__data(dso)->file_size)
> +	struct dso_data_entry *entry;
> +	u64 size =3D 0;
> +	enum dso_data_status status =3D DSO_DATA_STATUS_UNKNOWN;
> +
> +	mutex_lock(dso__lock(dso));
> +	entry =3D dso_data__find_entry(dso, type);
> +	if (entry) {
> +		size =3D __atomic_load_n(&entry->file_size, __ATOMIC_RELAXED);
> +		status =3D __atomic_load_n(&entry->status, __ATOMIC_RELAXED);
> +	}
> +	mutex_unlock(dso__lock(dso));
> +
> +	if (entry && size) {
> +		*entry_out =3D entry;
> +		*size_out =3D size;
>  		return 0;
> +	}
> =20
> -	if (dso__data(dso)->status =3D=3D DSO_DATA_STATUS_ERROR)
> +	if (status =3D=3D DSO_DATA_STATUS_ERROR)
>  		return -1;

[Severity: Low]
Should status =3D=3D DSO_DATA_STATUS_ERROR be checked before returning early
on a non-zero file_size here and in file_size()?

With the early status checks removed from dso__data_read_offset() and
dso__data_write_cache_offs(), a BPF entry whose bpf_size() cached a
non-zero file_size before bpf_read() set DSO_DATA_STATUS_ERROR will
bypass the error check and repeatedly retry reads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206224731.3306=
351-1-namhyung@kernel.org?part=3D8
