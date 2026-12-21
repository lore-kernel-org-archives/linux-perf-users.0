Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821236;
	b=KCav0Z6sIypvNw8HBL6t/EZIP5vY7QWBSeOiyJ9nqbksZYAZPBodXpfA5N63+uVYghHW
	 3jfjI4S20s2+o6sAo1rhFI0Twoet1Hx48nutDyNWEUEpmDTyYj9jZu8XVhrpYxcgRXunW
	 3C/mNyxPgddEfpvV6UBL2OvR+JC4f6juiYHL7BsYqqVCicrWrZ/QB94N6xMpWImjD5YKM
	 K1H3sI6MJORB9WwZXfQtlfapr+ZHsXkDFS/RiFH9TmugLbMbWAcM57TZ3MP4SYHZTNPhM
	 5LXhsR7S3gEGkTcEWhJE0sf5/CX4HA9vSroIMxnvgI9XE4KLVy9hpgS9Kd1/ZLCiDPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821236;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FaVgltHecAgpCfy6iI2tosaeSltnSmA+fuwak7r4SHI=;
	b=xUbdU57Eo7j9QJPcXdxAMu0/1Snl47RsTI26g64ouRPc6RsT93g+iuZVN2aXmpawwwDN
	 OzfOp9hnGBUh8p3c9Ei0qCj3hehQb8NsBEV3sND7RJlF5comydDfwgheIpKLISKyWVVQb
	 Wd6Eh2imN41UCHcZ/+PFFnN1om4gk/r4qMx2vvb6JjJRiNw+qOd0WsZC8BttYPBdk1w8B
	 D6hmTHj82a46RwtqdWMvrhEweBPaigEk/dyrN7c8mDTnAiY0e2a2fAafkV27xPqAe8I1G
	 a7azb45xCzRhmsD3NVYbRvu4hMBCxXpc0nSdyu5CiLUkzSu7JbQOnhxl/Zu4eYdkYzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KXtpTjMs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7993606A31A;
	Mon, 21 Dec 2026 02:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KXtpTjMs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5BBB1F000D9;
	Mon, 21 Dec 2026 02:47:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797821236;
	bh=FaVgltHecAgpCfy6iI2tosaeSltnSmA+fuwak7r4SHI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KXtpTjMsjRTOzKXDdba9hkvEMEerQKghEj/RJRhy3a8wyPaSdFaiUrYVlxSlrYZO3
	 UEKZmlP+biVk6+n8beLT71dXoHrvR6u6PJD6RtKcSVKZAr18jomvzCxRfCMaIZNrVL
	 Yr2jNfL4z2+amJ0IKB++DaxLZjYNlVMPcozYaVOnGGsHRx6Rn9kVrZP2yGh36RKnqd
	 BchEpVfUb+XrvNT6+1reHmD3F4nH8Y8iUcIHrOpdovLweohvNxjt2SWtFIIOURtB1w
	 FoqMiw406khl02bbqv3HkWJ+RseeNvzNrUsuPnsrCrQaMGLoeUByzB9/FB+Vj9kIb4
	 p9yHgUKytKvSg==
Message-ID: <sashiko-outbox-280875@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 9/9] kbuild: build the tools selected in
 tools/Kconfig as part of "make all"
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, linux-kbuild@vger.kernel.org
Cc: "Shuah Khan" <shuah@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Arnaldo Carvalho de Melo" <acme@kernel.org>, "Namhyung
 Kim" <namhyung@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Alexander
 Shishkin" <alexander.shishkin@linux.intel.com>, "Jiri Olsa" <jolsa@kernel.org>, "Ian
 Rogers" <irogers@google.com>, "Adrian Hunter" <adrian.hunter@intel.com>, "James
 Clark" <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 =?utf-8?b?VGhvbWFzIFdlacOfc2NodWg=?= <linux@weissschuh.net>, "Andrew Morton" <akpm@linux-foundation.org>, "Thorsten
 Leemhuis" <linux@leemhuis.info>
In-Reply-To: <20261220024640.1480089-10-sashal@kernel.org>
References: <20261220024640.1480089-1-sashal@kernel.org>
 <20261220024640.1480089-10-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 02:47:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] kbuild: perf BPF skeleton build races with vmlinux linking
  under make all
- [Low] kbuild: missing [*] marker for tools_build in make help
--

commit 187babab5e2c2212ca40115fd947e39f022a9473
Author: Sasha Levin <sashal@kernel.org>

kbuild: build the tools selected in tools/Kconfig as part of "make all"

This commit adds tools_build as a prerequisite of the all target when
CONFIG_TOOLS_BUILD is enabled, and updates tools/Kconfig and
tools/Makefile.kbuild to note that make all now builds the selected tools.

> diff --git a/Makefile b/Makefile
> index 1dabc8f79d26e..9fbdcfc7adf01 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -1651,6 +1651,10 @@ tools_build: headers
>  	$(Q)$(MAKE) -f $(srctree)/tools/Makefile.kbuild; ret=3D$$?; \
>  	$(MAKE) -f $(srctree)/tools/Makefile.kbuild __tools_report && exit $$ret
> =20
> +ifdef CONFIG_TOOLS_BUILD
> +all: tools_build
> +endif
> +
>  # ----------------------------------------------------------------------=
-----
>  # Kernel selftest

[Severity: Medium]
Can tools_build race with vmlinux linking during a parallel make all?

all: tools_build has no ordering against all: vmlinux, so make -jN runs
both concurrently.  When CONFIG_TOOLS_BUILD_PERF is enabled without
CONFIG_TOOLS_BUILD_PERF_MINIMAL, tools/perf/bpf_skel.mak evaluates
VMLINUX_BTF as a prerequisite of $(VMLINUX_H) via readelf -S.

Because tools/Makefile.kbuild does not unexport KBUILD_OUTPUT,
VMLINUX_BTF_ELF_PATHS inspects $(KBUILD_OUTPUT)/vmlinux (on out-of-tree
builds) or ../../vmlinux (on in-tree builds) while link-vmlinux.sh is
unlinking and relinking it:

vmlinux job                       tools_build job
link-vmlinux.sh                   perf (bpf_skel.mak)
                                    readelf -S sees old vmlinux
                                    adds vmlinux as prereq of vmlinux.h
                                    starts building bpftool
  vmlinux_link() unlinks vmlinux
                                    bpftool finishes
                                    make checks prereq vmlinux  <-- fails

On an incremental build, make can fail with "No rule to make target
.../vmlinux", or readelf can fail on a partially written vmlinux.  With
GEN_VMLINUX_H=3D1, bpftool btf dump also reads vmlinux concurrently with
ld, resolve_btfids, and sorttable.

Ordering tools_build after vmlinux, or preventing perf from picking up
the vmlinux being linked, would avoid the race.

[Severity: Low]
Should the tools_build entry in Makefile's help target also gain the
leading "*" marker?

make help states that make all builds all targets marked with [*], and
other Kconfig-conditional all targets such as modules and dtbs carry that
marker, whereas tools_build is still listed without it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220024640.1480=
089-1-sashal@kernel.org?part=3D9
