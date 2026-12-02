Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203586;
	b=dXNslVAsF6mriFllwni5md7txQFtb+e2nd2+HIWIMbJlSc/RZBcJQlyxPwgXLUuAw+E7
	 6LdLm/w/ghhMOtSPTcs9JWnHotHQQylQlTTCkLn5ldeyV2wtL3XLnaHCewIL8ROLXrMCf
	 9wUhhYgtuLugUBly7plG14iVLJEq5tLu3vDzwJcP5wWABIVb2QOG7PST0W0tqORRR1Gqq
	 qkQIuX+ztbYPvn2H92jxNCWWapfOIsJv4jQZn540lRIYEVFCeUXZ6kl3bDCmETNxp+41d
	 8VICSDbnZEYPlI6SeBM3WcxAMzJpSklzquCrUCsTQyeOfRqVYlwbxVMGWtDeBqAegVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203586;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xpwsQykff/hoFBjOn+xUVdLBUTeliJoyrNx6YHYviSM=;
	b=kD+eRlq1a910fJNF1rWFLA5tfHp2O9ffoKXPOT8rMQvSQavMVcfUiWqPvVoKJ5EUZOUA
	 OV1fUnDwqtnl5PV+I80ecI24yCPmt7S07fUL0TlXanvZz4qhxeOPsqUpQFIvnsbQKvV9F
	 pXRHhapGJ50l3L0Z89TV/vEm6H3z4plz860sH9unh867adcr4hURXBo3LB+EepPV9fEoB
	 n7BmPk5fznUWVEMN7ogoVO8H/rBQEmKDN2OmpMpkW7pRsHbmO4d+nCO+SvatR2QeddFVJ
	 Efhlv4czfDjb3cAT32tyZp6n8MTlZ+48+EXewKnMO1IY6DMlkM1l0eZPIapbH2R9ojg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2Um4JNU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835FA606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 09:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2Um4JNU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D43D1F000C1;
	Wed,  2 Dec 2026 09:26:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203586;
	bh=xpwsQykff/hoFBjOn+xUVdLBUTeliJoyrNx6YHYviSM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f2Um4JNUU12ylfRDJGVr5SNHmq6HmCZVNW9Y5OTUUIwBh6tmt7HmVyFwBMgiMYzG5
	 zhNoWzJr0vwhQjA2BZM3KU7jRbtN1qplGZOloZxX9n2DDprTf7IWQRiFHgtt1n+f8b
	 aQGN1JCis5Hyu+wTsHVOdlPAzkScC3j/gAyDUOhT6iamLmYLPYkkRK3jVaUdvVepwo
	 M5IiIrGLdm7LIkqH4wPRDglSoCa4VSeRzHuM+S1tU8TgY86N/0/kxc5dyrUHKWQo8H
	 srLE7rNiO6xngWhDuOdcy4HCNXQHDEy3dKCKv25uNPFvUsXpd23xO3hY/wvG3WcyuB
	 yNqqsmMYv6KfA==
Message-ID: <sashiko-outbox-245301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf bench breakpoint: Isolate watched variable to
 prevent SIGTRAP in active_thread
Reply-To: sashiko-reviews@lists.linux.dev
To: "Athira Rajeev" <atrajeev@linux.ibm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202092048.62028-1-atrajeev@linux.ibm.com>
References: <20261202092048.62028-1-atrajeev@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 09:26:25 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

> While running the new 'perf bench tests' suite introduced in the series
> "perf tests: Add coverage for the untested perf subcommands", a SIGTRAP
> core dump was observed on powerpc (ppc64le) when running:
>=20
>     # ./perf bench breakpoint enable -p 1 -a 1
>     # Running 'breakpoint/enable' benchmark:
>     Trace/breakpoint trap (core dumped)
>=20
> In bench_breakpoint_enable(), 'done' (flag passed to active_thread)
> and 'watched' (the target of the hardware read/write watchpoint) are both
> allocated as adjacent local stack variables:
>=20
> 	&watched =3D stack_base + 3   (1 byte)
> 	&done    =3D stack_base + 4   (4 bytes)
>=20
> On powerpc, hardware watchpoint match ranges are always 8-byte doubleword
> aligned (HW_BREAKPOINT_SIZE =3D 8). As a result, 'watched' and 'done' fall
> within the exact same 8-byte aligned doubleword window
> [stack_base ... stack_base + 7].
>=20
> When active_thread actively spins loading 'done', every atomic load
> instruction hits the hardware watchpoint set on 'watched', triggering
> an unhandled SIGTRAP and terminating the benchmark.
>=20
> Fix this by dynamically allocating 'watched' on the heap so it does
> not share an aligned doubleword with stack variables.
>=20
> Fixes: 68a6772f11dbb ("perf bench: Add breakpoint benchmarks")
> Signed-off-by: Athira Rajeev <atrajeev@linux.ibm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202092048.6202=
8-1-atrajeev@linux.ibm.com?part=3D1
