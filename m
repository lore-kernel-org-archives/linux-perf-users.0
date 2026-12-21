Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861695;
	b=MjG6fQ1TJDWOvxALjeg21wFYFjqY/dlhLTIBTnJK2T7foFsQYgrMpVfpslSVxmfCgUch
	 gqjWKGUljJwmV9Ii/cgbHzUSZdFUHjlAKjUcXL3c03S+3SrD3NyuI8ME3ufS+blLWcmvk
	 dl7Hh/I7aICMYffLoOujkfgDgzHT+gUIIwNwYBivnacIpbxrti84vGJz71gJ2lpNJMFpY
	 l1Ay+BXiHP1aLHzIgshzHEQMRzNeDArkpLqR2v3N42/5YhJEn0BTpNd4r1ONGPcXFMNP8
	 GDtKex/TCxjVdyJTNU+U4ruKMNtlojDkpmgwTONp5P1bPr1I5gCM2BiL0gKD2bldZ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861695;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XCHB2LSqPfNn8VwEJRXuWUwzJjF/AwhRZaQ81aqasUo=;
	b=VATaNAZ4418Hz1ZyFc8gy6GSeuwUw6exgZGSvzH3BrQw2cV3mz4UaDZ8SV2bKe4Gtb3y
	 cXMNzEughdFal9InWh1wETORmcn7MKBVVodA9BtcJ8e24UDolqv7RCyo3BSTDPQCliI+S
	 KEYnorFMb0XPrKrFtdqXe/H9VqvsbMCBhu9IeWzx6p+bn+qlXnHboZN2GHFmFmL1MMiFA
	 EW0BF0oSrvtR09HmZ18PN4zltaGnbJRja7mGYIiZF4y5S5F2xJYT72A7iiYoHRQzso188
	 YVlgVcmxIePFb/3WQ6mXLNiRxwcC/EMWUe8+QtJtHmVCh2Sw/WOglaV/QxA88D7pEFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNUmu1x8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362A9606A31A;
	Mon, 21 Dec 2026 14:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNUmu1x8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 786B61F000D9;
	Mon, 21 Dec 2026 14:01:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797861694;
	bh=XCHB2LSqPfNn8VwEJRXuWUwzJjF/AwhRZaQ81aqasUo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mNUmu1x8sB7ZpsEB3C+qsast8hVvFwyeN0gGx+SZtblP4MJNMUWuSmmFMY6HRmvuz
	 Daedw04742IpOOTe/k8glzA0DNxI/Lj9qYZNsVxacyj6iYr+b/PPJoTzZsaHHQv2zx
	 abnJHGlavA2e8lVd5V80jNspGJ6LbrXCnT4XOdLxACLmEFJYW57XT3EryKzLyOBqL3
	 WtHD+nHZCVRbw+FJ5fOHNtTsrx/9jlMqiKwIM+uncPomzxJmMYg3EW/7fXjzOF6QxX
	 ra7NpniIUW6NnsgCfDcDIex6Z3rmalL2aSNyjQNYHz/xPKhWnIM+cPxedHeAvLJNf/
	 u4NKo/vkSBOMA==
Message-ID: <sashiko-outbox-281763@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/2] selftests/perf_events: Add ptrace access test
 for stack/regs sampling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Elvand Lie" <elvandlie@gmail.com>
Cc: linux-perf-users@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <20261221135102.1770-3-elvandlie@gmail.com>
References: <20261221135102.1770-1-elvandlie@gmail.com>
 <20261221135102.1770-3-elvandlie@gmail.com>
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
Date: Mon, 21 Dec 2026 14:01:34 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] selftests/perf_events: insufficient Yama write checks in
  FIXTURE_SETUP()
- [Low] selftests/perf_events: missing CONFIG_SECURITY_YAMA in config
  fragment
- [Low] selftests/perf_events: FIXTURE_TEARDOWN() leaks
  yama.ptrace_scope on signal
- [Low] selftests/perf_events: unchecked waitpid() can cause false pass
  and child leak
- [Low] selftests/perf_events: drop_privileges(false) skips explicit
  capset() clearing
--

commit f1ecff8986955f87151fdfe8d40c6c2de25e22bb
Author: Elvand Lie <elvandlie@gmail.com>

selftests/perf_events: Add ptrace access test for stack/regs sampling

This commit adds a kselftest verifying that perf_event_open() enforces
PTRACE_MODE_ATTACH for user stack and register sampling under different
Yama ptrace_scope settings while keeping basic profiling, frame-pointer
callchains, and CAP_PERFMON access working.

> diff --git a/tools/testing/selftests/perf_events/ptrace_access.c b/tools/=
testing/selftests/perf_events/ptrace_access.c
> new file mode 100644
> index 0000000000000..118d376ecfe6e
> --- /dev/null
> +++ b/tools/testing/selftests/perf_events/ptrace_access.c
> @@ -0,0 +1,509 @@

[ ... ]

> +static int drop_privileges(bool keep_perfmon)
> +{
> +	if (keep_perfmon && prctl(PR_SET_KEEPCAPS, 1, 0, 0, 0) < 0)
> +		return -1;
> +
> +	if (setgroups(0, NULL) < 0)
> +		return -1;
> +	if (setresgid(UNPRIV_UID, UNPRIV_UID, UNPRIV_UID) < 0)
> +		return -1;
> +	if (setresuid(UNPRIV_UID, UNPRIV_UID, UNPRIV_UID) < 0)
> +		return -1;
> +
> +	if (keep_perfmon) {
> +		struct __user_cap_header_struct hdr =3D {
> +			.version =3D _LINUX_CAPABILITY_VERSION_3,
> +			.pid =3D 0,
> +		};
> +		struct __user_cap_data_struct data[2] =3D {};
> +
> +		data[CAP_TO_INDEX(CAP_PERFMON)].effective =3D
> +			CAP_TO_MASK(CAP_PERFMON);
> +		data[CAP_TO_INDEX(CAP_PERFMON)].permitted =3D
> +			CAP_TO_MASK(CAP_PERFMON);
> +		if (syscall(__NR_capset, &hdr, data) < 0)
> +			return -1;
> +	}

[Severity: Low]
Can drop_privileges(false) leave root capabilities intact if the test
inherits SECBIT_NO_SETUID_FIXUP?

cap_task_fix_setuid() skips clearing capabilities across setresuid()
when SECURE_NO_SETUID_FIXUP is set, so an unprivileged reader could keep
CAP_PERFMON or CAP_SYS_ADMIN and bypass the ptrace_may_access() check.
Calling capset() unconditionally with a zeroed capability mask when
keep_perfmon is false would ensure capabilities are always cleared.

[ ... ]

> +FIXTURE_SETUP(perf_yama)
> +{
> +	int paranoid =3D 0;
> +
> +	self->scope_saved =3D false;
> +	signal(SIGPIPE, SIG_IGN);
> +
> +	if (read_sysctl_int(YAMA_SCOPE_PATH, &self->orig_scope) < 0)
> +		SKIP(return, "Yama LSM not enabled");

[Severity: Low]
Should tools/testing/selftests/perf_events/config also enable
CONFIG_SECURITY=3Dy and CONFIG_SECURITY_YAMA=3Dy?

CONFIG_SECURITY_YAMA depends on CONFIG_SECURITY and defaults to n, while
the config fragment currently only sets CONFIG_PERF_EVENTS=3Dy.  Without
those options, defconfig builds using kselftest-merge will skip all six
tests in ptrace_access.

[ ... ]

> +	if (geteuid() !=3D 0)
> +		SKIP(return, "requires root to configure yama.ptrace_scope");
> +
> +	self->scope_saved =3D true;

[Severity: Medium]
Is checking geteuid() !=3D 0 enough to guarantee that yama.ptrace_scope
can be modified and privileges can be dropped?

In a container or unprivileged user namespace where euid is 0 but
/proc/sys is read-only or the process lacks CAP_SYS_PTRACE in
init_user_ns, yama_dointvec_minmax() rejects writes with -EPERM and all
six tests fail on ASSERT_EQ(0, write_sysctl_int(...)) instead of
skipping.  Probing a write of self->orig_scope back to YAMA_SCOPE_PATH
and checking CAP_SETUID/CAP_SETGID in FIXTURE_SETUP() would let those
environments skip cleanly.

Separately, write_sysctl_int() calls close(fd) before checking the
write() return value and always returns -EIO on failure, discarding the
actual errno such as EPERM or EROFS.

[ ... ]

> +FIXTURE_TEARDOWN(perf_yama)
> +{
> +	if (self->scope_saved)
> +		write_sysctl_int(YAMA_SCOPE_PATH, self->orig_scope);
> +}

[Severity: Low]
Can this leave the host-wide yama.ptrace_scope sysctl modified if the
test grandchild dies from a signal?

FIXTURE_TEARDOWN() runs inside the forked test grandchild, so an
abnormal signal after write_sysctl_int(YAMA_SCOPE_PATH, ...) skips
restoring self->orig_scope and can leave ptrace_scope lowered to 0 or
raised to 2.  Using FIXTURE_TEARDOWN_PARENT(perf_yama) runs cleanup in
the parent wrapper after waitpid(), restoring the sysctl even if the
grandchild terminates abnormally.

[ ... ]

> +	waitpid(reader, &status, 0);
> +	ret =3D WIFEXITED(status) ? WEXITSTATUS(status) : 106;
> +
> +out_kill_victim:
> +	kill(victim, SIGKILL);
> +	waitpid(victim, NULL, 0);

[Severity: Low]
Can an interrupted or failed waitpid() turn into a false pass here?

Because status is initialized to 0 and waitpid()'s return value is
ignored, EINTR leaves status at 0 so WIFEXITED(0) and WEXITSTATUS(0)
evaluate to 0, reporting success while leaving reader unreaped and
killing victim while reader may still be running.  run_descendant_test()
has the same unchecked waitpid(parent, &status, 0), and the cleanup
waitpid() calls also do not retry on EINTR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221135102.1770=
-1-elvandlie@gmail.com?part=3D2
