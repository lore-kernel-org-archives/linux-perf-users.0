Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836701;
	b=tV3gtDVbhuFtldwtlh/hGIllmJ6lqJSrCc5vhW1UK5jpHV+A76TLKEOyrIFPIM1Xi+T2
	 rtGtgaqX8uG4elEdfjAi/SZ6cdruKMNe9+iW4tk0AqW60ouVKbx2JzhPlsO0mVR6cZvil
	 PSS590BjgcWDaiAIaAF5J5a9WoizWVr4ZtTaMFjdq13Wh/QWo/YuQc5Em1Sb4wGV931yR
	 JoUKvsXOm16J91XJIAEaNUfd6PpHHxnFpmZKpGWbvWTomNs4EeiXKK9zieHhDRuGMOUGY
	 LW2+V9UunTRDRvCSbH8erD0Vvgqhps98hS6AqnsyY6QmUq4OexZHjZ3GJx+Lcf5JzSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gTnJNYhw2X40matnHSbimhg8EYezNeBowS93lQQfNaU=;
	b=vVnLV6369xYqnc11RgMHUEDy8qH4Z3kPIZAuUQTtCs5ulLoB6O/tMlMptSfbDF0H0uMQ
	 3huU3C0AzzOK2I+GgXDjHhYE/8HyzSFHhuMVX7DyTuXqpzbjXE3O3i2CnXzHMeIMct4Ud
	 3ylSeQVlnePOYTFLIsPOUmhAg/tXKFo5q32mWF0U15Gl4igNXLGFuSgY1XFdziyuxv1l6
	 T1g1ZWILtA5sMT+YqyI7VzTYCi5E0B31CbnA2Cao3JJSQ3BMf7j57nkiVd8b4QC44He/1
	 So6iuE0P/xVYmoA5zoNoO7+nHZUYZb/0L5i2CHTZIbFu/uZ4YxCg0E/QXMdxLmOlBaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6ajy6J6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99765606A31A
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 07:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6ajy6J6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29AF21F000D9;
	Mon, 21 Dec 2026 07:05:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836701;
	bh=gTnJNYhw2X40matnHSbimhg8EYezNeBowS93lQQfNaU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=I6ajy6J6C+G4IrmVF7T+JvjjX+j7/F/bRnIxtpIInqu9ljgnLZDNSEOVYUs1d1cyg
	 BRC6mlQWa3lozDLGT4wSm/G6uqtngrG42nZB6U0YUMTsXDp0C8bBXIvK3qavdrIXoC
	 JIRCsfWDxrjBheliXohobjykmzz2KMkazMd1Od8UOpI3xV2TWZsLhFsRsqR060jbqm
	 SXC+eYgiGpUVwo9kTvMB3vt1KZupOsL0NBFnqXiRNnrB4XtHuxabg33OSo6z2D/Qrm
	 T2vMSV58ZYt5/so8Ls19TKFHdzuYvgqKcKV9ZDThXJytELShuoztKOl0BEIfOvkceA
	 WZRAZ5qfLq87g==
Message-ID: <sashiko-outbox-281053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf stat: Count CPU time for names containing a
 closing parenthesis
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ng Tian Xun" <luckilystar08@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261221065402.13743-1-luckilystar08@gmail.com>
References: <20261221065402.13743-1-luckilystar08@gmail.com>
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
Date: Mon, 21 Dec 2026 07:05:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf test: test_stat_pid_comm() hangs on zombie child in
  POSIX sh
--

commit 46f6ed98c55b5640892024994cf61c9ee2809c34
Author: Ng Tian Xun <tianxun.ng@bytedance.com>

perf stat: Count CPU time for names containing a closing parenthesis

This patch changes read_pid_stat_field() to skip to the last ')' in the
/proc/PID/stat buffer instead of the first, so process names containing a
closing parenthesis do not break user_time and system_time reads. It also
adds a shell test in tools/perf/tests/shell/stat.sh for a task named
"perf (test)".

> diff --git a/tools/perf/tests/shell/stat.sh b/tools/perf/tests/shell/stat=
.sh
> index 7cd9999fd526b..d7f5fcb0faffb 100755
> --- a/tools/perf/tests/shell/stat.sh
> +++ b/tools/perf/tests/shell/stat.sh
> @@ -542,6 +542,31 @@ test_stat_delay() {
>    echo "stat -D test [Success]"
>  }
> =20
> +test_stat_pid_comm() {
> +  echo "stat -p tool PMU test with parentheses in comm"
> +  if ! env LC_ALL=3DC timeout 5s sh -c '
> +    printf "%s\n" "perf (test)" > /proc/self/comm || exit 1
> +    perf stat -x, --timeout 500 -e user_time,system_time -p "$$" &
> +    stat_pid=3D$!
> +    while kill -0 "$stat_pid" 2>/dev/null; do :; done
> +    wait "$stat_pid"
> +  ' > "${stat_output}" 2>&1 ||

[Severity: Medium]
Can this while loop hang until timeout 5s kills the subshell on systems
where /bin/sh is dash or BusyBox ash?

When perf stat finishes after 500 ms, it stays a zombie until wait runs,
and kill -0 still succeeds on a zombie child. Non-interactive dash does
not reap exited children inside a builtin-only loop, so wait "$stat_pid"
is never reached and timeout 5s fails the test.

Running the renamed busy loop in the background and perf stat in the
foreground with -p "$worker_pid", as test_stat_pid() does, would avoid
polling on a background child.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221065402.1374=
3-1-luckilystar08@gmail.com?part=3D1
