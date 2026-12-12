Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797054107;
	b=uZggy9t3ujCem6Qh4K+bem8C0daaKGfVc0fcYLbl/3C/FljOn/6q1qiI0vkEHt7jrizX
	 MUKzKk5Xo09c4+sPwp/45lA//B4EVUEI+HfAP9xZjc7LFUE6vuUciLFW5A5WrC9N997gi
	 G78jQqGRWCBd5ywxqnLgaBYCR9P4Bd8fJc+Yfk1zdPaIwlJFV+5bg/ojCUUasFCX2WiJw
	 2igIR+ZmaeoYu9WESjQNdyltbWPSkdOogPiW8DSA36ZW49Uo/HZ4uH2piy3tYZJx4djOV
	 wJz1tMcwfAAHGchk45kDonXiNxGjv9T2NGCiMcpaJYGAt+opB7850/mZG7imS3gGIwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797054107;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lr8MfIhLeqsc2vJKfIIAgBPZpsIf2jNym46IJlS4fN8=;
	b=BMXsMw1feFeUK+tzn+tl4pRRDaoAAlPrr9PAVgR6EwpjYiQDdbRa9VLUa94u3AEb8e2j
	 lb5iPbf145U2chBAEH0pkg1r8gk8FfJdGFVD93HYagkycVMz6A74jQ9APaAnCReDcYIvK
	 2UnLqPJSa02Ezo+R6V88VSS5LFeT0K1oy/0pVn5dSxlbhEOnAP5HctizZtZ98luKkwRPw
	 p1mrAv5AdpYYEulEb1NeW3RlOCmwrhJhKZ3y+cH6S6rInIAbHFrM7p53w8SrWTQTSdbLV
	 rphJtaDC08tvT4d+TKgSSeAgVz6JHEpj2s7JeYJC7LM0elqGGAYyqi9WeBhimz4sfUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dg2xz08E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8A0606A31A
	for <linux-perf-users@vger.kernel.org>; Sat, 12 Dec 2026 05:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dg2xz08E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D3A51F00936;
	Sat, 12 Dec 2026 05:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797054107;
	bh=lr8MfIhLeqsc2vJKfIIAgBPZpsIf2jNym46IJlS4fN8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dg2xz08ERQUH0Sj5IrVy5vACdVxvhQNE0q3wvpMaXfTsIpN4pjeIw3jKAhDt6V5Ui
	 S0sfh2zKPyY3kuaeNt+1PRh0ahb1MGPQp4xGQPsQlZ7XcO4pc0t4Dg5fJ0TKJafPch
	 oCXzYfDLAwyhdNQ73xS5qlOlbovgUDKaVbZsbEAQCgoeA4Z74Z+OA+PXTDaPR5zyOd
	 mguJFBwAyFPTHRMmYxuFMEuiSdY7m23sYqzmT5a/ELFBalIeGtJS1SypDDathjPnBe
	 3+b2PFB4N0NSFBX2puhsb4nG6bXQvbUr6Ndrdg60mVi0gERkIUm0Nebg0W6rA/b4X2
	 gIZ8ewS0ZICIg==
Message-ID: <sashiko-outbox-265100@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 21/26] perf dso: Order dso__lock() before
 dso__data_open_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261212051736.195902-22-namhyung@kernel.org>
References: <20261212051736.195902-1-namhyung@kernel.org>
 <20261212051736.195902-22-namhyung@kernel.org>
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
Date: Sat, 12 Dec 2026 05:41:46 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf dso: stale retries snapshot skips EMFILE eviction in
  try_to_open_dso()
- [Medium] perf dso: EMFILE retry races in __dso__find_binary_type()
  cache NOT_FOUND
- [Low] perf dso: try_to_open_dso() performs redundant opens under
  dso__lock()
- [Low] perf dso: try_to_open_dso() repeats mountns and filename lookup
  on EMFILE
--

commit b313c05654eab3e58a8e8161842aea9c806c0eba
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Order dso__lock() before dso__data_open_lock

This commit reverses the lock ordering between dso__lock(dso) and
dso__data_open_lock by dropping dso__data_open_lock while resolving and
opening files in try_to_open_dso(), and by narrowing dso__data_open_lock
in __dso__find_binary_type() to guard only close_first_dso() on EMFILE
retries.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index d62ec354d648c..3a66dd20ddaeb 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c

[ ... ]

> @@ -1039,7 +991,6 @@ static int dso__find_binary_type_locked(struct dso *=
dso)
> =20
>  #define FIND_MAX_RETRY  3
>  static int __dso__find_binary_type(struct dso *dso)
> -	__must_hold(&dso__data_open_lock)
>  {
>  	int ret;
>  	int retry =3D 0;
> @@ -1050,10 +1001,13 @@ static int __dso__find_binary_type(struct dso *ds=
o)
>  	mutex_unlock(dso__lock(dso));
> =20
>  	if (ret =3D=3D -1 && retry++ < FIND_MAX_RETRY) {
> +		mutex_lock(&dso__data_open_lock);
>  		if (dso__data_open_cnt) {
>  			close_first_dso(NULL);
> +			mutex_unlock(&dso__data_open_lock);
>  			goto again;
>  		}
> +		mutex_unlock(&dso__data_open_lock);
>  	}
> =20
>  	if (ret =3D=3D -1) {
> @@ -1071,29 +1025,16 @@ static int __dso__find_binary_type(struct dso *ds=
o)
> =20
>  enum dso_binary_type dso__find_binary_type(struct dso *dso)
>  {
> -	int ret;
> -
>  	if (dso__bintype_searched(dso))
>  		return dso__binary_type(dso);
> =20
> -	mutex_lock(&dso__data_open_lock);
> -	ret =3D __dso__find_binary_type(dso);
> -	mutex_unlock(&dso__data_open_lock);
> -
> -	return ret;
> +	return __dso__find_binary_type(dso);
>  }

[Severity: Medium]
Can dropping dso__data_open_lock across the EMFILE retry permanently
cache DSO_BINARY_TYPE__NOT_FOUND on a transient file-descriptor limit?

When two threads call dso__find_binary_type() on the same unsearched DSO
at RLIMIT_NOFILE with dso__data_open_cnt =3D=3D 1, the thread that does not
evict can poison bintype_searched before the retrying thread runs:

CPU0                                CPU1
__dso__find_binary_type(dso)        __dso__find_binary_type(dso)
  dso__find_binary_type_locked()
    -> -1 (EMFILE)
                                      dso__find_binary_type_locked()
                                        -> -1 (EMFILE)
  lock(&dso__data_open_lock)
  close_first_dso(NULL) /* cnt=3D0 */
  unlock(&dso__data_open_lock)
                                      lock(&dso__data_open_lock)
                                      /* dso__data_open_cnt =3D=3D 0 */
                                      unlock(&dso__data_open_lock)
                                      lock(dso__lock(dso))
                                      dso__set_bintype_searched(dso)
                                      unlock(dso__lock(dso))
  goto again:
  lock(dso__lock(dso))
  dso__find_binary_type_locked()  <-- returns NOT_FOUND

Similarly, in multithreaded perf top, a competing DSO open can claim the
evicted fd slot after dso__data_open_lock is dropped, exhausting
FIND_MAX_RETRY and hitting the same fallback.  Once bintype_searched is
set with DSO_BINARY_TYPE__NOT_FOUND, annotation, disassembly, DWARF
unwinding, and DSO data reads fail for that DSO for the rest of the
session, unlike commit "perf dso: Do not mark permanent error on EMFILE"
for set_open_status().

[ ... ]

> +static int try_to_open_dso(struct dso *dso, struct machine *machine,
> +			   struct dso_data_entry *entry)
> +	__must_hold(&dso__data_open_lock)
> +{
> +	enum dso_data_status status;
> +	long retries =3D dso__data_open_cnt;
> +
> +	if (entry->fd >=3D 0)
> +		return 0;
> +
> +	/*
> +	 * Keep lock ordering as dso__lock() -> dso__data_open_lock.  Drop
> +	 * dso__data_open_lock while resolving and opening the file inside a
> +	 * single mount namespace enter/exit cycle under dso__lock(), then
> +	 * re-check status and fd after re-acquiring dso__data_open_lock.
> +	 */
> +	do {
> +		int fd;
> +
> +		mutex_unlock(&dso__data_open_lock);
> +		mutex_lock(dso__lock(dso));
> +		fd =3D open_dso_once_locked(dso, machine, entry->type);
> +		mutex_unlock(dso__lock(dso));
> +		mutex_lock(&dso__data_open_lock);
> +
> +		down_read(&dso__data(dso)->lock);
> +		status =3D entry->status;
> +		up_read(&dso__data(dso)->lock);
> +		if (status =3D=3D DSO_DATA_STATUS_ERROR) {
> +			if (fd >=3D 0)
> +				close(fd);
> +			return -1;
> +		}
> +		if (entry->fd >=3D 0) {
> +			if (fd >=3D 0)
> +				close(fd);
> +			return 0;
> +		}

[Severity: Low]
Will concurrent callers for the same cold or evicted DSO now perform
redundant open_dso_once_locked() calls?

Because dso__lock(dso) is released before registering entry->fd and
entry->fd is not re-checked under dso__lock(dso), every waiter queued on
dso__lock(dso) serially runs mountns enter/exit, dso__get_filename(), and
open() only to close its duplicate fd when entry->fd >=3D 0.  This is hit
during default perf top startup, where multi-threaded synthesis calls
machine__thread_dso_type_maps_cb() -> dso__type() -> dso__data_get_fd()
on shared DSOs.

Under the new dso__lock(dso) -> dso__data_open_lock ordering, keeping
dso__lock(dso) held while re-acquiring dso__data_open_lock to re-check
entry->status and entry->fd before opening and to call register_open_fd()
would avoid the duplicate opens.

> +		if (fd >=3D 0)
> +			return register_open_fd(dso, entry, fd);
> +		if (fd !=3D -EMFILE || !dso__data_open_cnt || retries-- <=3D 0)
> +			return set_open_status(dso, entry, fd);

[Severity: Medium]
Can the retries snapshot taken before unlocking dso__data_open_lock skip
evicting cached DSOs on -EMFILE?

If a thread enters try_to_open_dso() when dso__data_open_cnt is 0 (for
example during a cold burst or after dso__data_close()), it records
retries =3D 0 before dropping dso__data_open_lock.  If concurrent threads
open and cache DSOs during the unlocked window and exhaust RLIMIT_NOFILE,
open_dso_once_locked() fails with -EMFILE, and retries-- <=3D 0 immediately
aborts without calling close_first_dso(NULL) even though
dso__data_open_cnt is now non-zero.

Initializing retries lazily from dso__data_open_cnt on the first -EMFILE
after re-acquiring dso__data_open_lock would preserve the livelock bound
while still allowing eviction of concurrently cached descriptors.

> +
> +		close_first_dso(NULL);
> +	} while (1);
> +}

[Severity: Low]
Is this retry loop intentionally repeating mountns enter/exit and
filename resolution on every -EMFILE retry?

Previously, open_dso() entered the mount namespace once and resolved the
filename once, while do_open() retried only close_first_dso(NULL) and
open().  When non-DSO descriptors (such as per-CPU perf event fds) leave
fewer than RLIMIT_NOFILE / 2 slots for DSOs, check_data_close() never
proactively evicts, so every subsequent DSO open hits -EMFILE on the
first attempt and repeats nsinfo__mountns_enter()/exit(),
dso__get_filename(), and dso__put_filename().

With dso__lock(dso) ordered before dso__data_open_lock, try_to_open_dso()
could keep the mount namespace and resolved filename across do_open_once()
retries and take dso__data_open_lock only to call close_first_dso(NULL).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212051736.1959=
02-1-namhyung@kernel.org?part=3D21
