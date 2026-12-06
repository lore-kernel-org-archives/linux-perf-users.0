Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598980;
	b=OyiHoUCToF/0iyNWa9TUrJ3hBFvnTXmfjUKYBBcYfbSXJtVCjYn0p8hbruLq4RO+iyDV
	 gLgUksYkOnMrlTLEytV3GOoFXAgp5ZhkqumGKdTJQJmjr7v28KotAD/mjyBkSQHWqj/zF
	 iZG6q2qbc6Jy2Qq8TQaavP6YMvFSb1LKkLo58Qmgz6tcypwMMt6VMNoYS0MER6ug112vm
	 L1jdC9FMid7nNuXRTFV6aXOqUOOVbgzWqsxPgMulr7u8rmdKVnUxdRFlowZ8tHID1CPk3
	 pjYedu0+EZqhV5Vha8mrydTCXZnWgaYtmCCObLr33TEBCHzlsP1QEdfrzmyt9jk/B3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598980;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=igQ5YuBcd8QpEkkUNmLSvdRwh//yo6l5o4fyhc1IMSo=;
	b=ZGyzBnvr3oGbCgf1znoYRXLXw3jzuBt0PYsk0phXd9Qjp8+PhoYU+hykbec5KvW75dZx
	 f4kSsJcePMZ0a5oiP6lmprerQPVT357+BlxzPG9LvM1xIUd3rpGA7SOrKSQBOdz43J1oG
	 wpkQ9KQopUnNwkvcFUw26WE6URSkkLnsV/ZpcA5AjnIQg/uYijqiHEIB4gCymsd4Mujw7
	 NLDnaplMS9LeR9oGl/S32ydmCCAV+QxTtG+xvaGy36rKklHNeXvcCNUQ55UEmHHXocT/T
	 rlMPYrVWqLHnJ4+ZQpba9nbUgVkboG0QPJbFjLCr6s6SRFOAne+arrZNG5OsRt3IHrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b/RkwvkS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33977606A330
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 23:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b/RkwvkS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5FFC1F00A07;
	Sun,  6 Dec 2026 23:16:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598979;
	bh=igQ5YuBcd8QpEkkUNmLSvdRwh//yo6l5o4fyhc1IMSo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b/RkwvkS/KQek4nhIfSWQbI+jyhFBrOUUbM5shdHW97HBANMwr+Rwk6xyfeFZ+bEE
	 ph6u7nxchWMRrOdbBij5WO3evccHzNe9mp1I9SxF3lSOpZ7qh0XqU+YugNaEa3xaEx
	 pauFpTD2rH82p8KQLpiZwX0cTdIpSn2ZvYwBrMCL68mjulfHAPYN0paW52mwEK0fWD
	 H1PS8yKcOfMO+yPlpXwe87Del9W0Y0+BlEo5pK/9wcEliidDRhG5//QF8YNsMbd8xO
	 H/WPTMb8Lc2XwC6O1rBe1Nb6luWA+aIrtEEhatMrEQ175FRV8fDQ0TaUFR4t66AyLR
	 fj/6pO/ykCoUQ==
Message-ID: <sashiko-outbox-253012@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 17/21] perf dso: Do not mark permanent error on
 EMFILE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206224731.3306351-18-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <20261206224731.3306351-18-namhyung@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:16:19 +0000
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
- [Medium] perf dso: pr_debug() in do_open() can clobber errno before
  EMFILE handling
- [Medium] perf dso: open_dso() self-eviction closes new fd and sets
  permanent error
- [Low] perf dso: stale EMFILE in __open_dso() prevents
  DSO_DATA_STATUS_ERROR
--

commit 08e65da6a041dfe1e51b47f748bfda068e4fde78
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Do not mark permanent error on EMFILE

This commit returns -errno from do_open() and updates try_to_open_dso()
to keep entry->status as DSO_DATA_STATUS_UNKNOWN instead of
DSO_DATA_STATUS_ERROR when open_dso() fails with -EMFILE.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 5b11dcbb7f117..ec0b8b9275d71 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -608,7 +608,7 @@ static int do_open(char *name) __must_hold(&dso__data=
_open_lock)
>  		close_first_dso();
>  	} while (1);
> =20
> -	return -1;
> +	return errno ? -errno : -EINVAL;
>  }

[Severity: Medium]
Can pr_debug() in do_open() clobber errno before it is checked for EMFILE
and returned here?

Right after open() fails, do_open() calls pr_debug("dso open failed: %m\n")
before testing errno !=3D EMFILE or returning -errno.  With verbose logging,
pr_debug() calls veprintf(), which invokes fprintf_time()/vfprintf() (or
ui_helpline__vshow()) without saving and restoring errno.

If that overwrites errno, do_open() exits its retry loop and returns the
clobbered value instead of -EMFILE, so try_to_open_dso() permanently sets
DSO_DATA_STATUS_ERROR.  Saving errno into a local variable immediately
after open() fails would avoid this.

> @@ -1047,19 +1047,26 @@ enum dso_binary_type dso__find_binary_type(struct=
 dso *dso)
>  	return ret;
>  }
> =20
> -static void try_to_open_dso(struct dso *dso, struct machine *machine,
> -			    struct dso_data_entry *entry)
> +static int try_to_open_dso(struct dso *dso, struct machine *machine,
> +			   struct dso_data_entry *entry)
>  	__must_hold(&dso__data_open_lock)
>  {
>  	int fd;
>  	enum dso_data_status status;
> =20
>  	if (entry->fd >=3D 0)
> -		return;
> +		return 0;
> =20
>  	fd =3D open_dso(dso, machine, entry);
> -	status =3D fd >=3D 0 ? DSO_DATA_STATUS_OK : DSO_DATA_STATUS_ERROR;
> +	if (fd >=3D 0)
> +		status =3D DSO_DATA_STATUS_OK;
> +	else if (fd =3D=3D -EMFILE)
> +		status =3D DSO_DATA_STATUS_UNKNOWN;
> +	else
> +		status =3D DSO_DATA_STATUS_ERROR;
>  	__atomic_store_n(&entry->status, status, __ATOMIC_RELAXED);
> +
> +	return fd >=3D 0 ? 0 : fd;
>  }

[Severity: Low]
Can a stale EMFILE in thread-local errno cause try_to_open_dso() to leave
a permanently unopenable entry in DSO_DATA_STATUS_UNKNOWN?

__open_dso() calls dso__get_filename() without clearing errno =3D 0 (unlike
dso__find_binary_type_locked()).  If dso__get_filename() returns NULL
without a failing syscall (for example, stat() succeeds on a non-regular
file), __open_dso() returns the stale -errno unchanged.

When an earlier open left errno =3D=3D EMFILE, __open_dso() returns -EMFILE
instead of -ENOENT, so this branch keeps the entry in
DSO_DATA_STATUS_UNKNOWN and subsequent accesses keep retrying the open.
Clearing errno =3D 0 before dso__get_filename() in __open_dso() avoids this.

[Severity: Medium]
Can open_dso() self-evict the newly opened entry and return -1, causing
try_to_open_dso() to permanently mark it as DSO_DATA_STATUS_ERROR?

tools/perf/util/dso.c:open_dso() {
	...
	if (fd >=3D 0) {
		entry->fd =3D fd;
		dso__list_add(dso);
		check_data_close();
		return entry->fd;
	}
}

When dso is the sole entry on dso__data_open and dso__data_open_cnt reaches
fd_limit (for example, if get_fd_limit() returns 1 or one DSO opens
fd_limit binary types), check_data_close() calls close_first_dso(), which
closes the just-opened fd on dso itself and resets entry->fd to -1.

open_dso() then returns -1 instead of a valid fd or -EMFILE, so
try_to_open_dso() permanently stores DSO_DATA_STATUS_ERROR and all later
reads or size queries on that valid entry fail.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206224731.3306=
351-1-namhyung@kernel.org?part=3D17
