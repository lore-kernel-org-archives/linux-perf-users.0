Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840827;
	b=pKoiew4u7d0M0N3Xuncv/aONGZiR/X3DYHA9CCxltUUp6Iy8u25ZfZebv0MkTUExQA+Y
	 y7z1zcBSMFPafLn+toDdGMesfbdaxtOCZVUPLjmr1SZh2d5/zjgtKQmDftYwaZk9/fGPT
	 WicOspIB3LUknaCqslezzQR85YuvY/6epCn21brSF2h5rysFCl/XKcqzcMMthO5aU16Dy
	 ETH7Sb8GIIMJ+2gigYRlE/eJnNVKDr5apDNpDAb+dJTP2tmivgnhTPE0wEtJ3Y0VfqjXi
	 w/ExOXd/u4FfyI0q/UJsyPhX8Z+9k5vu2trJzfGbUt8WSLxsEAf2B/rBbjBisEzhfOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840827;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f46ZnsYgz+4qvL/SqfwI+jh9PMNStC2yVfBZ9fkSBWA=;
	b=2amObpkEIwtapv/vR3XjGf6cvi+xCxKqw3W8P6SsyFEqunmbzS0tk7tQKmC70n6hZ1pF
	 P8AutJCG7JLA6fRJYXibvNhZpHLfHCF6w7QpZ4hCh6vBrPx4rEIneZ5RTgRO+XEkzUCfa
	 6fuL27a12cTod51t/zVmx7os/9NTAnDpFOoBUFVZ7J+lTWnIo9qKaSfcspr3aiL7T+nEe
	 BvsDwBE+PhMbxdXR1rl+KWXNZn1HCpzilutD1IegLAmp0tY+BD+Lz32UZa/ABcgZ3TxVc
	 C9mDbmbXP9oc/6tU8xvAAwNjTpSU8JvxxvMY3Ypom6eHstOHMeQC5IYwT8uMGvRgeZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTp4CXPF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE5B606A31A
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 08:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTp4CXPF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC4DD1F000D9;
	Mon, 21 Dec 2026 08:13:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840826;
	bh=f46ZnsYgz+4qvL/SqfwI+jh9PMNStC2yVfBZ9fkSBWA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YTp4CXPFdPKRyOKWDMnsI2fAZ71pEpuXNO4Vk7UoQKg4qC0YCBZMffhCIa/sHwNUZ
	 11j7Y2n8SqDg5OHHGbZfkv3dP4VuvjVMhbPB9d0vgBqt7/GSRvOdkkVP9qgoR6o3tY
	 Y7tG3GBTv9M0uyRfydWO1uvteDPO6x4/MvrW87I4nurpv9Ek+4+WvBoa4YipVIw+5O
	 +AO1hR+NFkiIHlZagtWG4EdaFslqv9rQeCbi9c7sUV86VMb/Soh7BoaVY4H2NLcqh8
	 8d3oud85QDxwJtsN7alPs6EBq5r67o31aPZGmAF+8ekdYutc6pF/1izr/4Bmp9td3s
	 Bj2cwBGQLsQUg==
Message-ID: <sashiko-outbox-281189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf stat: Count CPU time for names containing a
 closing parenthesis
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ng Tian Xun" <luckilystar08@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261221080413.92419-1-luckilystar08@gmail.com>
References: <20261221065402.13743-1-luckilystar08@gmail.com>
 <20261221080413.92419-1-luckilystar08@gmail.com>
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
Date: Mon, 21 Dec 2026 08:13:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf: direct access to private struct io fields in
  read_pid_stat_field()
- [Low] perf test: missing INT/TERM traps leak worker in
  test_stat_pid_comm()
--

commit 840292fa4520934915a0db0cf1e47dd5d58a9c12
Author: Ng Tian Xun <tianxun.ng@bytedance.com>

perf stat: Count CPU time for names containing a closing parenthesis

This commit updates read_pid_stat_field() to skip to the last ')' in
/proc/PID/stat so task names containing a closing parenthesis do not
break user_time and system_time parsing, and adds a shell test for it.

> diff --git a/tools/perf/tests/shell/stat.sh b/tools/perf/tests/shell/stat=
.sh
> index 7cd9999fd526b..01234830d262f 100755
> --- a/tools/perf/tests/shell/stat.sh
> +++ b/tools/perf/tests/shell/stat.sh
> @@ -542,6 +542,38 @@ test_stat_delay() {
>    echo "stat -D test [Success]"
>  }
> =20
> +test_stat_pid_comm() {
> +  echo "stat -p tool PMU test with parentheses in comm"
> +  if ! env LC_ALL=3DC timeout 5s sh -c '
> +    worker_comm=3D"perf (test)"
> +    (
> +      printf "%s\n" "$worker_comm" > /proc/self/comm || exit 1
> +      while :; do :; done
> +    ) &
> +    worker_pid=3D$!
> +    trap "kill $worker_pid 2>/dev/null || :; wait $worker_pid 2>/dev/nul=
l || :" EXIT

[Severity: Low]
Can this leak the background worker when the test is interrupted?

In POSIX sh, an EXIT trap does not run on an uncaught SIGINT or SIGTERM,
and background jobs in a non-interactive shell ignore SIGINT.  Ctrl-C
kills sh without running the trap while worker_pid keeps spinning in the
busy loop.

Trapping INT and TERM alongside EXIT would avoid leaving the worker
behind.

[ ... ]

> diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
> index 9022d6fe99932..b752c7d3cf016 100644
> --- a/tools/perf/util/tool_pmu.c
> +++ b/tools/perf/util/tool_pmu.c

[ ... ]

> @@ -161,6 +162,7 @@ static int read_pid_stat_field(int fd, int field, __u=
64 *val)
>  {
>  	char buf[256];
>  	struct io io;
> +	char *comm_end;
>  	int c, i;
> =20
>  	io__init(&io, fd, buf, sizeof(buf));
> @@ -170,8 +172,12 @@ static int read_pid_stat_field(int fd, int field, __=
u64 *val)
>  		return 0;
> =20
>  	/* Skip comm. */
> -	if (io__get_char(&io) !=3D '(' || !read_until_char(&io, ')'))
> +	if (io__get_char(&io) !=3D '(')
>  		return -EINVAL;
> +	comm_end =3D memrchr(io.data, ')', io.end - io.data);
> +	if (!comm_end)
> +		return -EINVAL;
> +	io.data =3D comm_end + 1;

[Severity: Low]
Should read_pid_stat_field() avoid reaching into the internal struct io
cursor fields directly?

Reading io.end and mutating io.data bypasses the api/io.h interface and
io__fill_buffer(), coupling tool_pmu.c to struct io's buffer layout and
assuming the PID and comm prefix fit in the initial read.

Using io__getline() or adding a helper in tools/lib/api/io.h would keep
struct io encapsulated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221080413.9241=
9-1-luckilystar08@gmail.com?part=3D1
