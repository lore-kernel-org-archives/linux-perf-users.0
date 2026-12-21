Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844099;
	b=T5W9aJSdzEZ/Q6wTwBoaTvc5T6KcPUK64qx/1EDSriNJbW87QZu1/cLj2QZbiL+0Hixq
	 5tSx7enq+aUum7gj4Dc3QOJmSb4O/0DWBNlbmPl3z5ZatMQcIB+NI+pCWHUOiU91dqQrU
	 Kfzz+7GgQ1HBVBhzjLO224rK7/nckfFbnxDkSr+rC/tSW5Uro0ZkR7dHpnbPLMHkHugeS
	 9/pIIFivZxGUzX0VUZ9qC7RPnjIp7vjMNEx3P67lHngB/wBATWl+fceFerCzjdEL5uvFI
	 IVCT3Kmisq/cYN7P6xl+/F0JQY3hMfg0wdinW78aALE8G6Kl/QM/GO23QOLkmOqPzzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HRofsZTofUfO0mDg5J1MMtp+9sMs4rPm9nxHJJ1vX0A=;
	b=N+whHIm09HRLSn6M3fLm91OGs9B3ZiZwEgpjxo3Lxf3bgeFkZRwXR2NIslI1F/LZXmrK
	 C7ysKinz4XJlYTZj9+wV0OLV5WqFzKBWkx2ffHJd8fz1BMvyRZ+Zhmh7aOjEQahH75nHV
	 l/0V7zJFMkOOencASAGUdI0xqJX+jY9YmPHbMt1Py/mPqpA2iaKXtrQ7A+ei1d8s4BL1Q
	 jU044+suMoNyJlqcvjemnWVZkX0Ar1W4Kyb+8RWgRIK9Jm5RgzVtSYD/MfRV0yulnZ8Ic
	 xxP1xnCibm+IaEsvjn0Mp61TXZPWr/4dILKISk10eENzcu0B1zS2sGwGQXPnBsHDLTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WijmAMZA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CA9606A31A
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 09:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WijmAMZA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86DA71F000D9;
	Mon, 21 Dec 2026 09:08:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797844098;
	bh=HRofsZTofUfO0mDg5J1MMtp+9sMs4rPm9nxHJJ1vX0A=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WijmAMZAHAF1/1UkbiwfDmEtWzoZin0Skl0GPJYrvKpx/e1goMjIiGiG/BokWu2Rm
	 DggIW00HXD3mjF2vleHdV7krqZytpV9Bj9Wy7qalBgan8aCAbTRON3ew6WHTHGQ2XZ
	 zToDLD89GK4iZ0+SQJjE6G1n8VUJI00fcbcu/ScjjkBveFB8+zQLKc2Uo9hbNrEYpZ
	 uFDGHQrw11eC2Pyadm9eWpRusSftuHJpLJP+bcGIVgE4m6XcZYdgb3qZbwlHAmROU+
	 MLk1cfxb0qPptqlZk8cbxEYEFqJMo/jpewY6+7Hyvpv6ifCzGbB4M9BmJ0OMRUaR1g
	 SWlNFnhLqEYwA==
Message-ID: <sashiko-outbox-281306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] perf stat: Count CPU time for names containing a
 closing parenthesis
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ng Tian Xun" <luckilystar08@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261221085711.51893-1-luckilystar08@gmail.com>
References: <20261221080413.92419-1-luckilystar08@gmail.com>
 <20261221085711.51893-1-luckilystar08@gmail.com>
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
Date: Mon, 21 Dec 2026 09:08:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf: direct access to internal struct io fields in
  read_pid_stat_field()
- [Low] perf tests: trailing newline embedded in worker comm in
  test_stat_pid_comm()
--

commit 6791abd5e21a000eacaa5a7613bb4b53b8febfe4
Author: Ng Tian Xun <tianxun.ng@bytedance.com>

perf stat: Count CPU time for names containing a closing parenthesis

This patch changes read_pid_stat_field() to skip to the last ')' in the
read buffer when parsing /proc/PID/stat comm fields, and adds a shell
test for a task name containing parentheses.

> diff --git a/tools/perf/tests/shell/stat.sh b/tools/perf/tests/shell/stat=
.sh
> index 7cd9999fd526b..12c730b4c1b70 100755
> --- a/tools/perf/tests/shell/stat.sh
> +++ b/tools/perf/tests/shell/stat.sh
> @@ -542,6 +542,45 @@ test_stat_delay() {
>    echo "stat -D test [Success]"
>  }
> =20
> +test_stat_pid_comm() {
> +  echo "stat -p tool PMU test with parentheses in comm"
> +  if ! env LC_ALL=3DC timeout 5s sh -c '
> +    worker_comm=3D"perf (test)"

[ ... ]

> +    (
> +      printf "%s\n" "$worker_comm" > /proc/self/comm || exit 1
> +      while :; do :; done
> +    ) &

[Severity: Low]
Does writing a trailing newline to /proc/self/comm embed a literal
newline in tsk->comm?  comm_write() passes the written bytes to
__set_task_comm() without stripping newlines, so the worker name becomes
"perf (test)\n" instead of "perf (test)" and /proc/PID/stat spans two
lines.  Using printf "%s" "$worker_comm" > /proc/self/comm avoids
embedding the newline.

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
Should read_pid_stat_field() avoid directly reading io.end and mutating
io.data?  Those fields are internal cursor state managed by
tools/lib/api/io.h, and bypassing io__fill_buffer() couples tool_pmu.c to
struct io's layout and the assumption that the initial read covers the
full comm field.  Adding a helper in tools/lib/api/io.h or parsing a
local read() buffer directly would keep struct io encapsulated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221085711.5189=
3-1-luckilystar08@gmail.com?part=3D1
