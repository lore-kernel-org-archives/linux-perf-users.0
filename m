Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380416;
	b=XCEoxWSft63FayfX5i/rRxzAmknTTNAD7QiMqN5ODhB8SW/NTch+ECqkqyQRDRy2nL1C
	 WW6GYWlcg/dsbNRqujXcnHVLb7mp3j2yYJZLLtj0F1s+ZqubNWOIg0BCU8iyiMctjzO7D
	 HvxrN2jREyn8mwZpV8rv30sMzj6rBWRMX3dl8nv8cqsofzu0626RH/VZmjd1gKVsAv6LQ
	 crzLUFnY+NLtjMUaZ3mZh0zwyMza/3lIti4tjyK1qfy1xl7Nj0ix+ADMs3yTw0zrD1rsI
	 Wgfv0JBBx/Xz61dBz9zc/fQI7AJ659jtQ2l3Pyq0gTUQ9/DdXvxhJdhP9BUih1sk/YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380416;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dhPvtQAOM4UJ/pjlYicdNeQffAHN6gKtxVHe6CISnmI=;
	b=B9LqnrGL7H9V6KWnDfO9BnrgxV9eXBN5evn0z/ya4JvPObt6T7lwZgcQM8wH9jfgZZdE
	 aVwqTwAwfYkjWAOs35WH5XhS5c4eCG5eXmGV96ynsznw8ikV3OuqJi1JX3nVaHJ/q3blR
	 c0wK1Q2MH5HSFCCOqSmCyrNLkoAA0v273G6VTWpg+5YfekiqDua2XJkkeCoUTTcKk2X1Z
	 BJ+UgC9N7SH+LZ5EEci7LNulZCcszmWOdZIzlDjQJSu6OlCC0rordtmo2k3BmoacL+TqL
	 3YkESYzAceJJuEPWkF55L3+AwWmv7VjAcSTFhW1vL4iEzW/yVhYeqpH9BNlRWmJrx6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nq35rNkT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCA9606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 00:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nq35rNkT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C9CE1F00936;
	Wed, 16 Dec 2026 00:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380416;
	bh=dhPvtQAOM4UJ/pjlYicdNeQffAHN6gKtxVHe6CISnmI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nq35rNkTeiceU8X0IyTm8e+xyq1yVsXid2e6u1dXGq53PtwIa8EVsZ9dE8rdTMirK
	 8YReS3chleHJI9nqCQ/XVdKLGSrnYTDmnaaTKWq9x7d0kUBCjkoSKBIEmdnXf9BoSL
	 o8BpcQMSjB0JRYr8f2pxWAAKVl2aBwz8wxfQRd33WJC6+yheQRa4TR8upHm8GS9qaA
	 dBCzQhqbgicMz2XL3Zh4FwwRPaVXDRAoqYXcRklD9pY+u/vJ/Q100zzTq4NsVD/Rhp
	 TyaPo3NGtp+qtVmfAIbKQTBvLNwyvodVsvZSHTylcKc8uRR5FBqPMG5ho2pR7C10vE
	 d4ey+DuSv1ZTA==
Message-ID: <sashiko-outbox-271694@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/6] perf test: Skip the data symbol test when
 recording is not permitted
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216001035.571700-7-acme@kernel.org>
References: <20261216001035.571700-1-acme@kernel.org>
 <20261216001035.571700-7-acme@kernel.org>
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
Date: Wed, 16 Dec 2026 00:20:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf test: AMD probe misses skip under perf_event_paranoid >=3D
  2
- [Medium] perf test: broad perf_event_paranoid glob skips
  non-permission AMD failures
- [Low] perf test: duplicated permission probe logic across AMD and
  non-AMD branches
--

commit 535fbd7c2e8189e3f7f5f3ae9d8f449111da482c
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf test: Skip the data symbol test when recording is not permitted

This patch probes 'perf mem record' before running the data symbol
workload so the test skips when recording is denied, checks the record
exit status, and removes the temporary stderr file on cleanup.

> diff --git a/tools/perf/tests/shell/test_data_symbol.sh b/tools/perf/test=
s/shell/test_data_symbol.sh
> index 8d47f14a88027..22fe8f438f41f 100755
> --- a/tools/perf/tests/shell/test_data_symbol.sh
> +++ b/tools/perf/tests/shell/test_data_symbol.sh

[ ... ]

> @@ -80,12 +80,40 @@ if (($is_amd >=3D 1)); then
>  		fi
>  	fi
> =20
> +	# Probe with a trivial workload, with the same flags as the real
> +	# record below: '-C 0' needs CPU event access, denied to
> +	# unprivileged users with kernel.perf_event_paranoid >=3D 1. Only a
> +	# permission refusal is a skip, not a failure of the symbol
> +	# resolution; other probe failures fall through so the real
> +	# record below reports them (a broken record must not skip).
> +	# LC_ALL=3DC keeps the text match locale-independent.
> +	if ! probe_out=3D$(LC_ALL=3DC perf mem record -o /dev/null -C 0 -- true=
 2>&1 >/dev/null); then

[Severity: Medium]
Can this AMD probe miss the skip under kernel.perf_event_paranoid >=3D 2?

On AMD CPUs without IBS_CAPS_BIT63_FILTER running kernels without the
IBS swfilt format term, the first perf_event_open() fails with -EACCES
in perf_allow_kernel().  record__open() calls evsel__fallback(), which
retries with exclude_kernel set and drops its warning when verbose =3D=3D 0.

On the retry, perf_event_alloc() -> perf_ibs_init() runs before
find_get_context() checks perf_allow_cpu() and returns -EINVAL.  The
resulting error string does not match the case patterns below, so the
probe falls through and the test fails instead of skipping.

> +		case "$probe_out" in
> +		*ermission*|*perf_event_paranoid*|*"Access to performance monitoring"*)
> +			echo "Skip: cannot record memory events on this system"
> +			exit 2
> +			;;
> +		esac
> +	fi

[Severity: Medium]
Can matching *perf_event_paranoid* turn unrelated AMD record failures
into skips?

Because the AMD probe omits --all-user, record__open() prints a
non-fatal warning after evsel__open() succeeds whenever
symbol_conf.kptr_restrict is active (for example, as root with
kptr_restrict >=3D 2 or with CAP_PERFMON and kptr_restrict >=3D 1):

tools/perf/builtin-record.c:record__open() {
    ...
	if (symbol_conf.kptr_restrict && !evlist__exclude_kernel(evlist)) {
		pr_warning(
"WARNING: Kernel address maps (/proc/{kallsyms,modules}) are restricted,\n"
"check /proc/sys/kernel/kptr_restrict and /proc/sys/kernel/perf_event_paran=
oid.\n\n"
    ...
}

If a later step such as record__mmap() fails for a non-permission
reason, probe_out still contains perf_event_paranoid and the test skips
instead of failing.  evsel__open_strerror() already prints "Access to
performance monitoring" for EPERM and EACCES, making this glob too broad.

>  	# perf mem/c2c internally uses IBS PMU on AMD CPU which doesn't
>  	# support user/kernel filtering and per-process monitoring on older
>  	# kernels, spin program on specific CPU and test in per-CPU mode.
> -	perf mem record -vvv -o ${PERF_DATA} -C 0 -- taskset -c 0 $TEST_PROGRAM=
 2>"${ERR_FILE}"
> +	perf mem record -vvv -o ${PERF_DATA} -C 0 -- taskset -c 0 $TEST_PROGRAM=
 \
> +		2>"${ERR_FILE}" || { cat "${ERR_FILE}" >&2; exit 1; }
>  else
> -	perf mem record -vvv --all-user -o ${PERF_DATA} -- $TEST_PROGRAM 2>"${E=
RR_FILE}"
> +	if ! probe_out=3D$(LC_ALL=3DC perf mem record --all-user -o /dev/null -=
- true \
> +		2>&1 >/dev/null); then
> +		case "$probe_out" in
> +		*ermission*|*perf_event_paranoid*|*"Access to performance monitoring"*)
> +			echo "Skip: cannot record memory events on this system"
> +			exit 2
> +			;;
> +		esac
> +	fi
> +
> +	perf mem record -vvv --all-user -o ${PERF_DATA} -- $TEST_PROGRAM \
> +		2>"${ERR_FILE}" || { cat "${ERR_FILE}" >&2; exit 1; }
>  fi

[Severity: Low]
Can the permission probe and record error handling be factored into a
helper?  Both branches duplicate the same probe, case patterns, and
stderr reporting, differing only in -C 0 versus --all-user (and taskset
-c 0), which risks the two copies drifting out of sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216001035.5717=
00-1-acme@kernel.org?part=3D6
