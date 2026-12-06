Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598297;
	b=WC0ZKlGPbZTt+zrVVGARunRn6RWe/6P43cVJ9JNmFRP12B54U56yHbJSOiiS1zIC7mXm
	 13yNwk58GaKAV2zpowbquPI3Kk2geCOc/iKI9LDS7w1hDJnJh6VKp20yRBDxHLPs3jfEa
	 wDvgAx7K1IqXv5crpjybpWxyPTZz0Hm3GTcVSGhrjQpuvGvFcwtmC8hL8czKDjcvtEUda
	 R2hoXflzhnlHCz68QYalBlNKygJT6H/KABENKRij5LM/NKY6kHRLKZkMOPpTEt97YYaUH
	 C8CyG1dbrySsDpeYKk7hWIR1Qr3uIgk08zcZPrqQFMBdztl/QQtP/5RpDsAK6chR/Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598297;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jwgR1qfpEnK1+YnXI9Zrgt5cnmpJf3Zk2rm1n5JCxFw=;
	b=yGxjAFuUCp9vwr0AuXOhgYYZLq1grMDs+0a+uDGAcLmy0sHrgOV6V5YCODlvYrJeHikD
	 U+n5lT7pt2+jleUReUY/h//6g9pq4UOaDKvaXzaYxHczPxUcahakcbqpfUIELG2BjF6TX
	 n22Pf5TO0DXSA2SKQvMUy1kZ8Yj6GOJ5Rj/uYrfIEZaNv8yFhWr1823hivOGm/0geI0zM
	 DB0uuum17ua1CmuqorQStFiA8b0OgJVJQ59ipcj0uOxzSaR8MU3RpPkv6Rp8uOBB5LS4g
	 qmGNvnz/0+BDkB1/VHFQ4QQyM7GBpdklmw8vtt5bScnHV5G8pmBFdcldqWeEgIinaEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvmSdAAI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D5660A383A
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 23:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvmSdAAI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EA8B1F00A15;
	Sun,  6 Dec 2026 23:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598296;
	bh=jwgR1qfpEnK1+YnXI9Zrgt5cnmpJf3Zk2rm1n5JCxFw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KvmSdAAI7eknbmYeKDbemaH+sbWSWY1Ue3wYD9+5FS8jaab+jwYgb7NOWY1snLXhS
	 NJOxQVjXQmmNglcMWsaehhuBNlI1eCiM5vz8zfWKjSHLVuMnZ0kCe+ttOQRhjNNmIq
	 M5cvVZJ+rzELGYKm43nOdC+JET6fq+YQN6cUuZ1j65+l1CKfVkGzQNqRX8ShmrLEuF
	 xxflRC/R0wMOnxxXP1EdIBQr0dtm5VyZoDNADsktmiRx2miBTb642snACMfHSLagQM
	 fhrmmQx3G0/PiN8qrdBPUuWsBXUgvuoMUciadYLlh0ogEEksezbSbdLDFd0KYLyR3y
	 bxUF5uHWFhKxw==
Message-ID: <sashiko-outbox-252994@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 14/21] perf test: Add tests for multiple binary types
 in DSO data cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206224731.3306351-15-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <20261206224731.3306351-15-namhyung@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:04:56 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] perf dso: open_dso() self-evicts and fails when sole DSO hits
  fd_limit
- [Low] perf test: uninitialized unlink() paths in
  test__dso_data_multi_type()
- [Low] perf test: TEST_ASSERT_VAL() bypasses out_cleanup in multi_type
  DSO tests
- [Low] perf test: missing reset_fd_limit() in
  test__dso_data_multi_type_cache()
- [Low] perf test: stray dso_cnt initialization in
  test__dso_data_cache()
- [Low] perf test: missing explicit POSIX headers in dso-data.c
--

commit 0992e282df3937cc0826f33306b2fd0ca8130d35
Author: Namhyung Kim <namhyung@kernel.org>

perf test: Add tests for multiple binary types in DSO data cache

This commit adds two subtests to suite__dso_data to verify per-binary-type
sizes, file descriptors, data caches, error isolation, closing all open
types on dso__data_close(), and evicting and reopening all file descriptors
for a DSO when the fd limit is reached.

> diff --git a/tools/perf/tests/dso-data.c b/tools/perf/tests/dso-data.c
> index 5f1f379abc144..fd449d09d50c7 100644
> --- a/tools/perf/tests/dso-data.c
> +++ b/tools/perf/tests/dso-data.c
> @@ -1,5 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0
>  #include <dirent.h>
> +#include <errno.h>
>  #include <stdlib.h>
>  #include <linux/kernel.h>
>  #include <linux/types.h>

[Severity: Low]
This isn't a bug today, but the new code introduces rmdir(), write(),
close(), unlink(), perror(), and PATH_MAX without explicitly including
<unistd.h>, <stdio.h>, and <limits.h>.  Right now those declarations are
pulled in transitively via tools/lib/api/fs/fs.h and tools/perf/util/dso.h,
so a header cleanup there could break glibc or musl builds.

[ ... ]

> @@ -262,7 +264,7 @@ static int test__dso_data_cache(struct test_suite *te=
st __maybe_unused, int subt
>  {
>  	struct machine machine;
>  	long nr_end, nr =3D open_files_cnt();
> -	int dso_cnt, limit, i, fd;
> +	int dso_cnt =3D 0, limit, i, fd;

[Severity: Low]
This looks like a stray edit: test__dso_data_cache() assigns
dso_cnt =3D limit / 2 unconditionally before any read and has no earlier ju=
mp
to cleanup.

[ ... ]

> @@ -413,10 +415,333 @@ static int test__dso_data_reopen(struct test_suite=
 *test __maybe_unused, int sub

[ ... ]

> +static int test__dso_data_multi_type(struct test_suite *test __maybe_unu=
sed,
> +				     int subtest __maybe_unused)
> +{
> +	char symfs[] =3D "/tmp/perf-test-symfs-XXXXXX";
> +	char bin_path[PATH_MAX], dbg_path[PATH_MAX];

[ ... ]

> +	if (create_symfs_dirs(symfs))
> +		goto out_cleanup;
> +
> +	scnprintf(bin_path, sizeof(bin_path), "%s/bin/multi_test", symfs);
> +	scnprintf(dbg_path, sizeof(dbg_path), "%s/usr/lib/debug/bin/multi_test.=
debug", symfs);

[Severity: Low]
Can this pass uninitialized stack buffers to unlink()?  If
create_symfs_dirs() fails, execution jumps to out_cleanup before
scnprintf() populates bin_path and dbg_path, and out_cleanup calls
unlink(bin_path) and unlink(dbg_path) unconditionally.  Formatting both
paths before create_symfs_dirs() (or initializing them to empty strings and
guarding unlink()) avoids the uninitialized read.

[ ... ]

> +	symbol_conf.symfs =3D symfs;
> +
> +	dso =3D dso__new("/bin/multi_test");
> +	TEST_ASSERT_VAL("Failed to get dso", dso);

[Severity: Low]
Does TEST_ASSERT_VAL() bypass out_cleanup here and in
test__dso_data_multi_type_cache()?  Because TEST_ASSERT_VAL() returns
TEST_FAIL directly, any assertion failure leaves global symbol_conf.symfs
pointing to the dead stack array symfs[], leaks open DSO fds and
dso__data_open entries, and leaves RLIMIT_NOFILE lowered in
test__dso_data_multi_type_cache().

In forked mode run_test_child() calls check_leaks() and aborts on the
leaked fds, while under --dont-fork later tests run in the same process
with the dangling symbol_conf.symfs and leaked state.  In
test__dso_data_multi_type(), dso__put(dso) would also need to move into
out_cleanup if assertions jump there instead of returning.

[ ... ]

> +	/* Check separate fds per binary type. */
> +	TEST_ASSERT_VAL("Failed to get binary fd",
> +			dso__data_get_fd(dso, &machine,
> +					 DSO_BINARY_TYPE__SYSTEM_PATH_DSO, &fd1));
> +	dso__data_put_fd(dso);
> +	TEST_ASSERT_VAL("Failed to get debuginfo fd",
> +			dso__data_get_fd(dso, &machine,
> +					 DSO_BINARY_TYPE__FEDORA_DEBUGINFO, &fd2));

[Severity: Medium]
Can opening multiple binary types on the only DSO in dso__data_open
self-evict the descriptor that was just opened?

Since commit "perf dso: Maintain separate fd and cache per binary type",
open_dso() stores entry->fd before calling check_data_close():

tools/perf/util/dso.c:open_dso() {
    ...
	if (fd >=3D 0) {
		entry->fd =3D fd;
		dso__list_add(dso);
		/*
		 * Check if we crossed the allowed number
		 * of opened DSOs and close one if needed.
		 */
		check_data_close();
		return entry->fd;
	}
}

When this DSO is the sole entry on dso__data_open and dso__data_open_cnt
reaches fd_limit (for example, when RLIMIT_NOFILE is small or get_fd_limit()
falls back to 1), check_data_close() calls close_first_dso(), which closes
all entries on the current DSO and resets entry->fd to -1.  open_dso() then
returns -1 and try_to_open_dso() permanently marks entry->status as
DSO_DATA_STATUS_ERROR even though __open_dso() succeeded.

[ ... ]

> +static int test__dso_data_multi_type_cache(struct test_suite *test __may=
be_unused,
> +					   int subtest __maybe_unused)

[ ... ]

> +	remove_symfs_dirs(symfs);
> +	setrlimit(RLIMIT_NOFILE, &saved_rlim);
> +
> +	nr_end =3D open_files_cnt();

[Severity: Low]
Should out_cleanup call reset_fd_limit() after restoring RLIMIT_NOFILE?
may_cache_fd() in tools/perf/util/dso.c caches static fd_limit while it is
non-zero, so without reset_fd_limit() the cache limit remains pinned to
the lowered test value for subsequent tests under --dont-fork.  For the
same reason, test__dso_data_multi_type() does not call reset_fd_limit() to
clear any cached limit left by test__dso_data_reopen().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206224731.3306=
351-1-namhyung@kernel.org?part=3D14
