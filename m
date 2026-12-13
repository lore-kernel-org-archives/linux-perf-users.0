Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194734;
	b=1ExoMk5FtGYrGOEFHu7K23aRvQcH3JVGmZ/29YI0K3etcguO97lCviQQqGqCjJfaEa+6
	 yM2DhMmjIe/KSVClR+tYUEhBW9S4AVI6vIy6Nz2A3HLHHV45CUpfyt1Hp7tMB3W3wcrFo
	 E2sc1kmP5aAjwUBL1jT3LJgusBK5mcGjfneSHCP0wR57p207ANg/vH+k9DH4Swl1D8q9N
	 niMLkZ7/GdctiBsdVKv0RFdE1mWWL/PuOdZ/bYMRfQgsBkCqeuDcuGutGi74ik8IHPmPX
	 ZuHkaLVq/a7mqJqtWeGDN2k50HlLwGw630F0vJ0wtd5Z5RoS9bNMIvzPb+wzpFkbIMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194734;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ltv4XRijNaUnfs1yvq9PnLAkYOohW/2UL2qZI8HP15M=;
	b=KjpduPJflhOpGysiztchLgAJ73WLOowgBh3oI4X+FhzfbOEdPjqP2LgfJOf8C1jj8E6P
	 kg8mqeybrYYDZwHlm8XaG+0kI0+HRxIrJShCGAvwvaKLIpGpFUWoimbSIAwqFYlYNl76p
	 Eg1kU6P2BylhYCFAHFxkOgvZ1i9mhMxUzaw7+rZ7DdZE945a/lHWh0FrjX+jGMdQL89B1
	 UuJBNckzR3X3S3uoryInMNfcHPsCPRUs9QcdQ6UXkbi9o4xCODwTE2US2AruUeBYhsHPe
	 q2y22NhN+bUHJ61Dti9r8LMcV4F+CLreDvHlp1swsiH1aOF9F+pTBDK3Z9tZVbAL6SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O94FT9Cn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2E1606A327
	for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 20:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O94FT9Cn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 789E51F00936;
	Sun, 13 Dec 2026 20:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194733;
	bh=ltv4XRijNaUnfs1yvq9PnLAkYOohW/2UL2qZI8HP15M=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=O94FT9CnDFwZqqFBWVq4NU0LBMZ7S4cUGBwIQbT0dPK2j/4hpM+xvNg217hAK41RU
	 tE6mhBZ6jiTnXtQ2H5ODm7exnOvJaDctjGuazSnffnTdQVUjhpi9E/wuR4J+MToVgQ
	 TLIJpMx/L3+O1y46fbaGy3B+P67Wo14xE1xR81bhPKCEfSCcbBmr9vhgGxKo1PSNJj
	 WCIH3ZuRWHr1kJNv5pU5a7hFrwXf6KuOn/Iu6kbBUesNw2jjisi5DKTviRxQsYpTXm
	 skhIFYfpBVDj0Iso7aaCV6atNKpQOgMQY36Zv5f8fU0xfd+zG/XchbikcZyju0+9tQ
	 y5HCEtE6itHEA==
Message-ID: <sashiko-outbox-267239@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 8/8] perf test: Skip the data symbol test when
 recording is not permitted
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261213203354.18620-9-acme@kernel.org>
References: <20261213203354.18620-1-acme@kernel.org>
 <20261213203354.18620-9-acme@kernel.org>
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
Date: Sun, 13 Dec 2026 20:45:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf test: unconditional skip masks perf mem record and
  workload failures
--

commit 9fba304377f06c41d98c8a293bae69d1562783b8
Author: Arnaldo Carvalho de Melo <acme@kernel.org>

perf test: Skip the data symbol test when recording is not permitted

This commit makes the data symbol shell test exit with status 2 (skip)
when perf mem record fails, and removes the temporary ERR_FILE in
cleanup_files().

> diff --git a/tools/perf/tests/shell/test_data_symbol.sh b/tools/perf/test=
s/shell/test_data_symbol.sh
> index 8d47f14a88027..ab42fc1842000 100755
> --- a/tools/perf/tests/shell/test_data_symbol.sh
> +++ b/tools/perf/tests/shell/test_data_symbol.sh

[ ... ]

> @@ -83,9 +84,20 @@ if (($is_amd >=3D 1)); then
>  	# perf mem/c2c internally uses IBS PMU on AMD CPU which doesn't
>  	# support user/kernel filtering and per-process monitoring on older
>  	# kernels, spin program on specific CPU and test in per-CPU mode.
> -	perf mem record -vvv -o ${PERF_DATA} -C 0 -- taskset -c 0 $TEST_PROGRAM=
 2>"${ERR_FILE}"
> +	perf mem record -vvv -o ${PERF_DATA} -C 0 -- taskset -c 0 $TEST_PROGRAM=
 \
> +		2>"${ERR_FILE}" || record_failed=3D1
>  else
> -	perf mem record -vvv --all-user -o ${PERF_DATA} -- $TEST_PROGRAM 2>"${E=
RR_FILE}"
> +	perf mem record -vvv --all-user -o ${PERF_DATA} -- $TEST_PROGRAM \
> +		2>"${ERR_FILE}" || record_failed=3D1
> +fi
> +
> +# '-C 0' above needs CPU event access, denied to unprivileged users
> +# with kernel.perf_event_paranoid >=3D 1: an environment that cannot
> +# record at all is a skip, not a failure of the symbol resolution.
> +if [ ${record_failed} -ne 0 ]
> +then
> +	echo "Skip: cannot record memory events on this system"
> +	exit 2
>  fi

[Severity: Medium]
Can this unconditional exit 2 mask real regressions in perf mem record or
the datasym workload as skips?

__cmd_record() propagates both internal recording errors and non-zero
child exit codes or signals, so a crashing "perf test -w datasym" or a
broken perf mem record command sets record_failed=3D1 and reports a skip
instead of a failure.

ERR_FILE is also never inspected or printed before cleanup_files()
deletes it, discarding all stderr diagnostics.

Unlike data_type_profiling.sh, which runs a trivial-record probe to skip
and fails if recording the workload fails, this skips on the workload
itself.  Using a separate trivial probe (or checking ERR_FILE for
permission errors) would avoid hiding real failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213203354.1862=
0-1-acme@kernel.org?part=3D8
