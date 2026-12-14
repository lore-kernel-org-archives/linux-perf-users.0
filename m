Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228733;
	b=uNk81LkdTGwZXdc2LmpVmDNc55W75T9yTF0yKCVNApFjuZtHq3CYuGjRR795DbYxqitH
	 yTDPnJNtQ8kPbEprASDvxCL4I6BpHtvu5TUijicNrizKMwchK+Y1Y9cWmaJ9VuzWXq+il
	 nMbYBQkxB5hxpD5OVHAypGxI6EpgA6wCMNAzXNvNPpK6JM0HEjJd29UfMp6oLheaph1Md
	 s7RTCgte4ETJ9hYamSHH/HDQrsuGfqDjrb8Cedsb05F0DLkn67Liix6NNs/yL5BbCiKRh
	 LV5YqTIS8yL7JpLlmzAdmPAt3DY6oORU+3bVZbMK3Dnz03XDCd7iBHyudvpeaZf4VaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228733;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yGA/bMewPn0CBguKmVZ0xMynSPoHW6QvrRKhXAddLqE=;
	b=RuyJ1bZnplLn/a2Uo89lkw2Jbj+ef6kq3oVU/VPrXnPRwEPCn0mTs0/QcsKhzoFlar65
	 q/Trjhap0CjWNQPuIqnRaCRWalIzxIScMVJrKoTA9gOj/qUqngiq7qZlpf9WODRm5iM3g
	 Z1T+EkJcRctChaKNPAz7LIqV0kHayh071Zfo3SKF8GQ3t7/NQvWPN1CMJdwbo3oVUpHx6
	 5zjsPutrC0s998FX3FSLFtfb44jV0H9MMrQCXM4aLs2MqYCoqpJTRTQSa116WrjEHknzn
	 n87elpJTIxW9tH1F3uUbABbufkfJHRo0MtCdz/ZMNg9EFVCZKfIopu9PaGn6m9p6ZlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwktSmAG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 491F6606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 06:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwktSmAG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2C1F1F00936;
	Mon, 14 Dec 2026 06:12:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797228732;
	bh=yGA/bMewPn0CBguKmVZ0xMynSPoHW6QvrRKhXAddLqE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cwktSmAGJ7T8s7TXplAApgvkUBFhbEGVeDgRVF6reuddyGPnPl2juVTnHBaeoib1S
	 Yx6QbsVt9ydhlvvnTO9Dxik4kAzYPW/+SPK8efCB0wdM5IhnQiHkPYiM0VpMir1I0V
	 kPyHCG/zuupx6vb5bfzaDxSa/YYVVqupfw0PL2mYMjV402TRpo245hiUxHHyhReSBN
	 j2e1VYsyqbcI+XVmbGTnKDy9ZHcofxH1Is6pozsTiO3Sve7aRObgrLFbSAKUyn0itF
	 E+vLRHs5i9b7axi6zUgJ+uBr5L0yRup1oHz1GwyeTsDqwi4Bwq8A7E5UdDy/qxTsP6
	 9vPVJUj2UBhwA==
Message-ID: <sashiko-outbox-267890@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 6/6] perf test: Expand stat_bpf_counters_cgrp.sh for
 multiplexed and >128 events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214055428.1575757-7-irogers@google.com>
References: <20261214055428.1575757-1-irogers@google.com>
 <20261214055428.1575757-7-irogers@google.com>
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
Date: Mon, 14 Dec 2026 06:12:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf test: non-numeric minor version suffix breaks
  check_many_events()
- [Low] perf test: uncaught perf stat failures under set -e drop
  diagnostics
--

commit d8ff0867c2579afeab0d89cac40cd6b63629896d
Author: Ian Rogers <irogers@google.com>

perf test: Expand stat_bpf_counters_cgrp.sh for multiplexed and >128 events

This commit adds checks to stat_bpf_counters_cgrp.sh for multiplexed hardwa=
re
events and for running more than 128 events under BPF cgroup counters on
Linux 6.4+.

> diff --git a/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh b/tools/per=
f/tests/shell/stat_bpf_counters_cgrp.sh
> index d1b4632c17a3e..e6c5fbe9eeaeb 100755
> --- a/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh
> +++ b/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh
> @@ -72,10 +72,75 @@ check_evlist_expand()

[ ... ]

> +check_multiplexed_events()
> +{

[ ... ]

> +	multiplex_events=3D$(printf 'cycles,%.0s' {1..15})cycles
> +	multiplex_output=3D$(perf stat -a --bpf-counters --for-each-cgroup / \
> +		-e "${multiplex_events}" -x, sleep 0.2 2>&1)

[Severity: Low]
Can a failing perf stat invocation silently drop its diagnostics here?

The script runs with set -e, and this assignment captures 2>&1 without
guarding the exit status.  If perf stat exits non-zero (for example on a BPF
verifier rejection), the shell aborts before the verbose block can print the
error.  The many_output assignment in check_many_events() has the same issu=
e.

[ ... ]

> +check_many_events()
> +{
> +	if [ ! -r /sys/kernel/btf/vmlinux ]; then
> +		return 0
> +	fi
> +	IFS=3D'.-' read -r kmaj kmin _ <<< "$(uname -r)"
> +	if [ "${kmaj}" -lt 6 ] || { [ "${kmaj}" -eq 6 ] && [ "${kmin}" -lt 4 ];=
 }; then
> +		return 0
> +	fi

[Severity: Low]
Can a non-numeric minor version suffix in uname -r break the kmin check?

Release strings like 6.3~rc1-amd64 leave a suffix on kmin since IFS=3D'.-'
only splits on . and -.  The -lt 4 test then errors out as false, skipping
the guard on pre-6.4 kernels and failing against the 128-event limit.
Stripping non-digits with kmin=3D${kmin%%[!0-9]*} avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214055428.1575=
757-1-irogers@google.com?part=3D6
