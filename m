Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922032;
	b=Wpyb2papBt3Unloz3JDKssMWbNHSPuZHuExlsXAJMPKO2y6PXBKaiJrPJfJPqP9Gikqz
	 HmfHK0ft9e17OnOE/qm29Fm4OiejnbUoRMQ4COwytabx/1Q5ptvsHYujD8dz9R+fHzCIs
	 mMUIF46yMpJ3Zh9/MKhicVynEvzCCuE0drG7UhBVfld6GNtbvr3rfVjlklHcl8a/rudiJ
	 En3Gcu5STHcXZo98SZO4BHTsKTu7oTrBymwRbZwBL44iMkWq36YW6KLf8jAf/92Csdq1U
	 Pz+hz8eE8wfUo1mSkmlodyTb2PxLssjaCWjZQFQ+XMOdJf9b+O2orzQrwAza7k+pgAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922032;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zym03QXo+vy1z5pc8gn9fp/LM5Oj1Sz0MjJ57aWC21I=;
	b=v9RTKqVlUWsA0mgdBIP6bZLsgQglzg154BI6gYJw982k2w2vTU1qIP4AuuAOZgeqRhK9
	 NlGc5fLrORonA0uEVSeVGyVRGqnWomLNDwpud0a7fcKaB3znn/QsgyZdsBP435sxxLy4o
	 1Nj5MPSOZli1HyAD8KbrptFfnAYy8iW3+HtvCSczWz4zd7F9R5y3gDd360iK/5q6JYOBQ
	 FzYqYXB7A/+aRAhH7YrUGLAj9OpHPhKQrVEqW7vrnjpVWPvumcfvbEYhN6V/OxFbH0lF+
	 A0H+b6Dl3S2ZUB2kP+MPH0qzCTBnakpBuLfKtvFat3vpdYoSZ3egWemDtDdPK3Bn0zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i42ZtoJP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65ED606A33A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i42ZtoJP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D6991F00936;
	Thu, 10 Dec 2026 17:00:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922032;
	bh=Zym03QXo+vy1z5pc8gn9fp/LM5Oj1Sz0MjJ57aWC21I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i42ZtoJPLr5+5r70VA9JPfxSxhRXKE6w7ECi5IE1SG+E3UVAdvWtn4CcL2HUt8Lbp
	 CQ+piGdKkQyziDW83qxXKeHWaCmAtzgBjNTRDVhk9Ofnukd3wNgpbA0dnxWjbLPN07
	 iG9Ggt/uVzf0cbLMY4qs/D6T21T4bmoeO8pbNn4Jb4gw9m8SoIEul43UBZcvTP7zoF
	 KpGX/0ALCMENbYobn5q8r40u78NqnLzxcywkXun0pD9v/7QLWNDYyzQx7ennUxi0XN
	 eHj8nBcZnWjV1tuEW2Rb0XH33PZiYMrf14rVX5Uc13sZXlKh9nKuCIzEOx6JkV8Olz
	 6DGwq8F+Z4XeA==
Message-ID: <sashiko-outbox-261694@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 31/35] perf test cs-etm: Add a Java JIT source-line
 test
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-31-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-31-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 17:00:31 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] perf test cs-etm: missing libopencsd feature check in
  java-jit.sh
- [Low] perf test cs-etm: unused timeout prerequisite check in
  java-jit.sh
- [Low] perf test cs-etm: libperf-jvmti.so lookup misses installed
  ../lib*
- [Low] perf test: java-jit.sh EXIT trap leaks tmpdir on signal and skip
  exits
- [Low] perf test: unsynchronized JVMTI callback race in PerfJit.phase()
--

commit 991ee801c19edcde0f16c5f34dbf31a93a2869f6
Author: James Clark <james.clark@linaro.org>

perf test cs-etm: Add a Java JIT source-line test

This commit adds a CoreSight shell test that records a Java workload with
the JVMTI agent, injects the jitdump data, and checks that the decoded
source lines match the expected sequence across class reloading.

> diff --git a/tools/perf/tests/shell/coresight/java-jit.sh b/tools/perf/te=
sts/shell/coresight/java-jit.sh
> new file mode 100755
> index 0000000000000..4c47a5e9eca75
> --- /dev/null
> +++ b/tools/perf/tests/shell/coresight/java-jit.sh
> @@ -0,0 +1,65 @@

[ ... ]

> +# perf inject needs libdw to add source lines to the JIT ELF files.
> +perf check feature -q dwarf || exit 2
> +perf list pmu | grep cs_etm > /dev/null || exit 2

[Severity: Medium]
Should this also check for the libopencsd feature before running the test?

When perf is built without CORESIGHT=3D1, perf list pmu still reports cs_etm
from sysfs and perf record succeeds, but perf script hits the
cs_etm__process_auxtrace_info_full() stub and returns -1. Under set -e, the
test fails instead of skipping.

Adding "perf check feature -q libopencsd || exit 2", as done in
tools/perf/tests/shell/lib/coresight_exception.sh, would skip cleanly.

[ ... ]

> +command -v timeout > /dev/null || exit 2

[Severity: Low]
Is the timeout command check needed here? Neither java-jit.sh nor
PerfJit.java invokes timeout, so this skips the test in minimal environments
that do not have timeout installed (unless perf record was meant to be
wrapped with timeout).

> +for lib in "${LIBJVMTI:-}" \
> +	"$(dirname "$(readlink -f "$(type -P perf)")")/libperf-jvmti.so" \
> +	"${PREFIX:-/usr}/lib64/libperf-jvmti.so" "${PREFIX:-/usr}/lib/libperf-j=
vmti.so"; do
> +	if [ -f "$lib" ]; then
> +		LIBJVMTI=3D$(readlink -f "$lib")
> +		break
> +	fi
> +done
> +[ -f "${LIBJVMTI:-}" ] || { echo "SKIP: missing libperf-jvmti.so"; exit =
2; }

[Severity: Low]
Will this lookup miss libperf-jvmti.so in an installed perf tree?

make install places perf in $(prefix)/bin and libperf-jvmti.so in
$(prefix)/$(lib), with prefix defaulting to $(HOME). When PREFIX and
LIBJVMTI are unset, checking only perf's own directory and /usr/lib* misses
../lib64/libperf-jvmti.so and ../lib/libperf-jvmti.so relative to perf,
causing the test to skip or pick up an unrelated system copy.

> +
> +tmpdir=3D$(mktemp -d /tmp/__perf_test.coresight_java_jit.XXXXX)
> +trap '[ "$?" -eq 0 ] && rm -rf "$tmpdir" || echo "Java JIT test files re=
tained in $tmpdir"' EXIT
> +trap 'exit 1' TERM INT
> +
> +javac -g --release 11 -d "$tmpdir" "$script_dir/lib/PerfJit.java"

[Severity: Low]
Can this EXIT trap leave tmpdir behind in /tmp on interrupted or skipped
runs?

Because rm -rf "$tmpdir" only runs when $? is 0, a SIGTERM or SIGINT (such
as perf test timing out the script) hits the TERM/INT trap with exit status
1 and leaks tmpdir. Likewise, on JDK older than 11, javac --release 11 exits
with status 2, which perf test treats as a skip while the trap retains the
empty directory.

Removing tmpdir on TERM/INT and exit status 2, or checking javac --release
11 before mktemp -d, would avoid the leak while still keeping files on test
failures.

[ ... ]

> diff --git a/tools/perf/tests/shell/coresight/lib/PerfJit.java b/tools/pe=
rf/tests/shell/coresight/lib/PerfJit.java
> new file mode 100644
> index 0000000000000..30b22e952bd4c
> --- /dev/null
> +++ b/tools/perf/tests/shell/coresight/lib/PerfJit.java
> @@ -0,0 +1,82 @@

[ ... ]

> +        for (int i =3D 0; i < 20000; i++)
> +            work.run();
> +        command("enable");
> +        for (int i =3D 0; i < repeats; i++)
> +            work.run();
> +        command("disable");

[Severity: Low]
Can PerfJit.phase() race with HotSpot's asynchronous JVMTI callback and
cause intermittent test failures?

-Xbatch blocks until C2 installs the compiled method, but HotSpot still
dispatches JVMTI CompiledMethodLoad events asynchronously on its
ServiceThread.

compiled_method_load_cb() -> jvmti_write_code() samples perf_get_timestamp()
when the callback runs, so scheduling delays under parallel perf test runs
can push the JIT_CODE_LOAD timestamp past the traced work.run():

Main thread                        HotSpot ServiceThread
PerfJit.phase()
  for (i =3D 0; i < 20000; i++)
    work.run()
    (C2 compiles, queues event)
  command("enable")
  work.run()                       (delayed under CPU contention)
  command("disable")
                                   compiled_method_load_cb()
                                     jvmti_write_code()
                                       perf_get_timestamp() <-- after trace

perf inject --jit copies that timestamp to the synthesized PERF_RECORD_MMAP2
event. During perf script, cs_etm__process_event() decodes TRBE trace
earlier than the MMAP2 timestamp before installing the new JIT map, so the
traced instructions miss the symbol or match the old class's DWARF lines.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D31
