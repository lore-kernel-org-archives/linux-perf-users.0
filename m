Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797738570;
	b=n2xgI13qj4DDjKk3CfkiNa6yt+hd1tImOq4Q+ooFqlCZsp7VK/XywQ1FSPYBpJbg8s15
	 ClwQbXv1VuI/qi45ySLlXgQ38saqrvRQw0G3DcFzOrTE18mbha0i1Bgd0Zg7m8F5HKZc/
	 dnLlrq+mlQ6OPffJ6WSpW/CGzBcMWIIGV8J8311PjG8nLc/bYCwkSclrZvbllUQGGIjkF
	 EWqcnNuWcTS9x3ov/8C2bnq35WaIh9z1LhsyH4INefn5DWwokEbSYiCnIrcRenNT2UIAE
	 0AuWAWL7fN9HIE0MN4FtHplqB71Tm9MFts+rZUMVFGlvltE9tmlExMzjyn1D96Um+xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738570;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K3G3SnCxJ69PAmUpzoDYdKLJ+3WmRvFLhwepB/M0A2k=;
	b=GilPXSX1QTqXb/I/Ms3E3gnsc8xVx+nKUdH+yJMqW87xpBvGQ7+qg8Ze6Vh1r9nANgO6
	 B0ahHH3pCDpwzeZnqZwDtArMrV6dKjPk46o7hJ7yq9SeCYymPveTRXZFA36YeVNQdvszv
	 U9neeZhdvn78zPM/gAEAtF0s0aK3EJH/3d3USq1ZuxL6MT3Xzk6Y6AcEkEnkMAym5IsPn
	 Ehv+7fVZnklFVtnSXX0wp2sz50eQbmm0cZO2SUYRSQUxEce3HUI7DqZmt0bsLvvfdP+FE
	 xS9BW6vCcbcUeDyCtaGpyhqnhMy5dQBvqCf2OOjWEAJ0uzF7xI0/Y8bgg/nWb49yfZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiMpGDZE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC33606A31A
	for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 03:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiMpGDZE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D3981F000D9;
	Sun, 20 Dec 2026 03:49:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797738570;
	bh=K3G3SnCxJ69PAmUpzoDYdKLJ+3WmRvFLhwepB/M0A2k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FiMpGDZE6OaWbazZS/Krx/KouoU/cOUkoyCbs0aW08a7tL+9GLEhpXYRrxf/v/MSb
	 X8ciob2vsXi89HSLsvazLFS3Mh8oIWoeiuuozCCyrkAExLCJ0tws6woOXcezyUPEY0
	 3i8S/5k98cjiq1dWHHJlpN2Q4SG6F5xonMuFcFBdSG5XHbsCvNyHnSuIXZrl0JLp0u
	 zS5nWrmVQ9f5Y36ad6lvjixJlquypZjVdeI/lCjTBHhTLSeGxa0SBu3bO82xJokm24
	 VCYlnksRKStiAraMkC+1AJOXC0PPzGY3awxA3Bwx4uIJOv5Y7zzLLktowi1QmX2iQW
	 uXo5S8oZjDzog==
Message-ID: <sashiko-outbox-280092@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] perf test: Add shell test for perf data convert
 --to-pprof
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alireza Haghdoost" <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261219-perf-data-pprof-v1-5-c5c33b07f64d@uber.com>
References: <20261219-perf-data-pprof-v1-0-c5c33b07f64d@uber.com>
 <20261219-perf-data-pprof-v1-5-c5c33b07f64d@uber.com>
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
Date: Sun, 20 Dec 2026 03:49:29 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] perf test: masked perf record exit status in
  test_pprof_pipe() pipelines
- [Medium] perf test: /tmp TOCTOU race reusing perfdata in
  test_pprof_dwarf()
- [Low] perf test: unconditional multi-frame SUCCESS message in
  test_pprof_dwarf()
- [Low] perf test: cleanup() leaks perfdata.old backup created by
  test_pprof_dwarf()
- [Low] perf test: cleanup() clears EXIT trap on TERM/INT without
  exiting
--

commit 5d0d241bb75ec3f4322133eab9228afd09a8c592
Author: Alireza Haghdoost <haghdoost@uber.com>

perf test: Add shell test for perf data convert --to-pprof

This commit adds a shell test covering perf data convert --to-pprof in
file mode, --lazy-load-symbols parity, DWARF call-graph mode, and pipe
mode.

> diff --git a/tools/perf/tests/shell/test_perf_data_converter_pprof.sh b/t=
ools/perf/tests/shell/test_perf_data_converter_pprof.sh
> new file mode 100755
> index 0000000000000..c2762a1c6f10d
> --- /dev/null
> +++ b/tools/perf/tests/shell/test_perf_data_converter_pprof.sh
> @@ -0,0 +1,124 @@

[ ... ]

> +perfdata=3D$(mktemp /tmp/__perf_test.perf.data.XXXXXX)
> +result=3D$(mktemp /tmp/__perf_test.output.pprof.XXXXXX)
> +result_lazy=3D$(mktemp /tmp/__perf_test.output.pprof.lazy.XXXXXX)

[Severity: Medium]
Can creating perfdata directly in /tmp introduce a TOCTOU race when
test_pprof_dwarf() reuses it?

test_pprof_convert() writes sample data to perfdata, and
test_pprof_dwarf() then runs perf record -o "$perfdata" on the same
non-empty path.  In tools/perf/util/data.c, perf_data__open() ->
check_backup() derives the predictable "${perfdata}.old" path in /tmp,
removes it, and renames perfdata away before open_file_write() re-creates
it without O_EXCL or O_NOFOLLOW.

When perf test runs as root on a multi-user host, a local user can
pre-create a directory at "${perfdata}.old" to fail test_pprof_dwarf(),
or race the rename-to-open window to redirect or truncate output when
fs.protected_symlinks=3D0 or fs.protected_regular=3D0.  Putting the tempora=
ry
files inside a private directory created with mktemp -d avoids both.

> +
> +cleanup()
> +{
> +	rm -f "${perfdata}" "${result}" "${result_lazy}"

[Severity: Low]
Does cleanup() leak "${perfdata}.old" in /tmp?

When test_pprof_dwarf() reuses the non-empty "$perfdata" written by
test_pprof_convert(), check_backup() in tools/perf/util/data.c renames
the existing file to "${perfdata}.old".  That backup file is left behind
after every run with DWARF unwind support.

> +	trap - EXIT TERM INT
> +}
> +trap cleanup EXIT TERM INT

[Severity: Low]
Can a SIGTERM or SIGINT during an if-negated command resume execution and
leak recreated temp files?

In POSIX /bin/sh, returning from a TERM or INT trap does not exit the
script.  If a signal interrupts a guarded command such as the
"if ! perf record ..." call in test_pprof_dwarf(), set -e is suppressed,
execution continues into test_pprof_pipe(), and "$result" is recreated
after cleanup() has already cleared the EXIT trap.

[ ... ]

> +	perf data convert --to-pprof "$result" --force -i "$perfdata"
> +	validate_pprof "$result" "pprof DWARF call-graph conversion"
> +
> +	if command -v go >/dev/null 2>&1; then
> +		# Verify DWARF unwinding produced multi-frame stacks (>1 frame).
> +		if ! go tool pprof -traces "$result" | awk '
> +			/^---/ { if (n > 1) ok =3D 1; n =3D 0; next }
> +			/^[[:space:]]+/ { n++ }
> +			END { exit !(ok || n > 1) }'; then
> +			echo "pprof DWARF call-graph: expected multi-frame stacks [FAILED]"
> +			err=3D1
> +			return
> +		fi
> +	fi
> +	echo "pprof DWARF call-graph multi-frame check [SUCCESS]"

[Severity: Low]
Should this success message be inside the "command -v go" block?

As written, test_pprof_dwarf() prints the multi-frame check success line
even when go is not installed and the check was skipped.  Because
validate_pprof() sets err=3D1 and returns 0 on failure, it also prints this
success line when go is absent and validate_pprof() failed.

[ ... ]

> +test_pprof_pipe()
> +{
> +	perf record -o - -F 99 -g -- perf test -w noploop | \
> +		perf data convert --to-pprof - -i - > "$result"
> +	validate_pprof "$result" "pprof pipe conversion"
> +
> +	perf record -o - -F 99 -g -- perf test -w noploop | \
> +		perf data convert --to-pprof "$result" --force
> +	validate_pprof "$result" "pprof pipe conversion (implicit stdin)"
> +}

[Severity: Medium]
Can these pipelines mask a perf record failure and let test_pprof_pipe()
pass silently?

Under #!/bin/sh without pipefail, POSIX sh takes the pipeline exit status
only from perf data convert, so set -e ignores a non-zero exit from perf
record.  In tools/perf/builtin-record.c, __cmd_record() writes the pipe
header via perf_header__write_pipe() before starting the workload with
evlist__start_workload().

If perf record fails after writing that header, perf data convert hits a
clean EOF, serialize_profile() in tools/perf/util/data-convert-pprof.c
still emits a valid non-empty gzipped profile with zero samples and exits
0, and validate_pprof() accepts it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-perf-data-=
pprof-v1-0-c5c33b07f64d@uber.com?part=3D5
