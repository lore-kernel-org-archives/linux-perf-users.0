Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861807;
	b=jPjhRsmHFcw48uUEt55un3CIZxv3kLjG5b4pDgYctJdhAdlwotCGWstlNbiFZTw8K0yy
	 AaZ0/YH4zPi47gy4EbZ6kmNiRJo9Kqy82aahbqi2651VMWwb63MhhjHpXxglajQixpBGK
	 Xx+7ncENyqQLXHvaLjRBtsIB1ga5fj3RPA4jrroxpkMfWcoxiZVa7rptANCnLybtb+mYL
	 3sdDlIqS9JO066B6arOiKeyexsVbyoRrKtQ1r673RuHBgT+e5cF8RbYiZzeo27MrEW8cA
	 yeJBUV/eH5GU4QXKAJv/iOLWZ8bxfs7BjbHm05/pvXFR/Po/fgeO6qUPDyuI1zSWceQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861807;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xmUQvzTIMlPQjHsruUqqU/39ocfphyqOLh/WvGe62iQ=;
	b=dMqw0Oy8f1uUGqlLrGxDTe0SLTBhv7MjanSXXoPS9zcNYfv+z74vdsV3IvcyTJBkuwOq
	 oGBx9woUuiMfyqOeka1hcv/nH/jygTJ5IPIc+9644OwQwHlHRFGMT/SCDKJc4WczxyfD8
	 ab2VaNoRhSfIRI/uQAUbJ/RlH6fy0wJnhmGYUlR3QITeqR1rKEQBh5PxPbtHAqOmX8xBX
	 A44sZIMrOmy850gMiM4zz1oc34a4ZnlVyLpq1MXiQ3Ps3aQUL8x5JD2f0I+6Pi7jARx/G
	 PpLg16s9NWJ1uayu60IDbJiihDTrYFA11hteamdkG39YWNLO4r2SOX8DyQ2fDd/c0vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPeA5uJv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A933D606A33B;
	Mon, 21 Dec 2026 14:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPeA5uJv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 513181F008B4;
	Mon, 21 Dec 2026 14:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797861807;
	bh=xmUQvzTIMlPQjHsruUqqU/39ocfphyqOLh/WvGe62iQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bPeA5uJv6s2IC8Eo+a73Z8lGS97Sx8CLnHmCIhyS3lJ576sxE3r3XT/ZTMfZ1v2h0
	 kRY4+BagfCZiJMVZL7+BFF5Dm5CEQSwjGFXbfYWgPXEBOZyzKNcYGH3eEKPVyvnkGJ
	 Re4IHeBmHhI3rv9B9X4P0oH5JVYjjluK6JeAosbcQ4rYp+OcQkd429+RuGJTlYyOuY
	 Qwn/CszYjzlrIwCMaOSS/hSmpQgW/9dyEIajyAUseVcI1gZblYXOKIcmvGX4rQI8xp
	 iNyRVgNI9XfYe7P4pTcn60rYiwfV1aJpyoMSX+M5CqycqI6N0evb5bl61OHhbrlov5
	 VISolepl3NzuA==
Message-ID: <sashiko-outbox-281766@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/2] perf/core: Require PTRACE_MODE_ATTACH for user
 stack and register sampling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Elvand Lie" <elvandlie@gmail.com>
Cc: linux-perf-users@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <20261221135102.1770-2-elvandlie@gmail.com>
References: <20261221135102.1770-1-elvandlie@gmail.com>
 <20261221135102.1770-2-elvandlie@gmail.com>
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
Date: Mon, 21 Dec 2026 14:03:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf/core: perf_check_permission() misses aux_output
  PEBS-via-PT bypass
--

commit 4dbed2c04b015af8ec5028eb0c50582a9ac2f47a
Author: Elvand Lie <elvandlie@gmail.com>

perf/core: Require PTRACE_MODE_ATTACH for user stack and register sampling

This commit upgrades perf_check_permission() to require
PTRACE_MODE_ATTACH_REALCREDS when targeting another task without CAP_PERFMON
and sampling user stack or registers, and documents the requirement in
Documentation/admin-guide/perf-security.rst.

Link: https://github.com/KSPP/linux/issues/117

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 466f76ba50a3d..2a3874cae5c3c 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -14112,6 +14112,18 @@ perf_check_permission(struct perf_event_attr *at=
tr, struct task_struct *task)
>  		ptrace_mode =3D PTRACE_MODE_ATTACH_REALCREDS;
>  	}
> =20
> +	if (attr->sample_type & (PERF_SAMPLE_STACK_USER |
> +				 PERF_SAMPLE_REGS_USER |
> +				 PERF_SAMPLE_REGS_INTR)) {
> +		/*
> +		 * Sampling user stack memory or registers exposes target
> +		 * process memory and execution state, matching interfaces
> +		 * such as /proc/pid/mem and process_vm_readv() that require
> +		 * PTRACE_MODE_ATTACH when CAP_PERFMON is not held.
> +		 */
> +		ptrace_mode =3D PTRACE_MODE_ATTACH_REALCREDS;
> +	}

[Severity: Medium]
Does this miss attr->aux_output events using Intel PEBS-via-PT, which can
still capture the target's general-purpose registers under
PTRACE_MODE_READ_REALCREDS?

An unprivileged same-UID process can open an intel_pt event on a sibling
task, map its AUX buffer, and attach a grouped PEBS event with
attr->aux_output =3D 1, attr->precise_ip =3D 1, and attr->sample_type =3D 0.

intel_pmu_hw_config() enables PERF_X86_EVENT_PEBS_VIA_PT for any nonzero
precise_ip, and pebs_update_adaptive_cfg() unconditionally enables
PEBS_DATACFG_GP whenever precise_ip < 2:

arch/x86/events/intel/ds.c:pebs_update_adaptive_cfg() {
    ...
	if (gprs || (attr->precise_ip < 2) || tsx_weight)
		pebs_data_cfg |=3D PEBS_DATACFG_GP;
    ...
}

intel_pmu_pebs_via_pt_enable() then directs the CPU to write Adaptive PEBS
general-purpose register snapshots directly into the caller's mapped Intel =
PT
AUX buffer.  On Intel platforms with Adaptive PEBS and PEBS-via-PT, this
bypasses the new PTRACE_MODE_ATTACH_REALCREDS check under yama.ptrace_scope=
=3D1.

Should perf_check_permission() also upgrade ptrace_mode to
PTRACE_MODE_ATTACH_REALCREDS when attr->aux_output is set (and update
Documentation/admin-guide/perf-security.rst accordingly)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221135102.1770=
-1-elvandlie@gmail.com?part=3D1
