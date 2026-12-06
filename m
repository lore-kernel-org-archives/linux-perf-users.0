Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585758;
	b=VSbnTnX6ep3Q5gZxHIShmcEKjHgbBS8PkWT/EFWBu3YTkaLOu7uPalgn5gI3ouQvvz2q
	 rZ/ZLtOHAl+TUFoczGRx/+VxJ8ZgYF5ugUbw+lWRy/12MyefSkHLwm3Ry6CfpF7E+SM3h
	 cURKtNXv4qwutZs1zd+G+9KaCHOSXWvfoPxMxkLClUDAYv8V7Djy6pk6rrdDb1Vk6EL56
	 mjEp2XHiUTnT8nISs3kyZ5xomPXjTPJ7FehFvvrjS6865g0dp9uZh1joA0EtcoY37xd3T
	 v3svVt4mqv/a6i7AK85YQVQFkrA0qRFVvgD0+8aHVEY2PTcc4c7hrvjNqGHUAgYX4tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585758;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=iKOSBARhgRo1G/2qbPU/ZfKRXnA3N3E38jwxRTWQFo4=;
	b=jdbMC5OvZ2kbMoMz6ZetevfhBgfIQ8eqPGgQBRCkm3+xj+jnxw3jyIFLHnCKti+vaCjh
	 fMWgjI4BlGArMscgq9KMa8eaubPgJsPNos0W6tM7xPPyL/IBvJ7JcYHbhowXVHbYDJVoV
	 +QlksaZKMgQiALCuBOQexJcxWIho7IOSyrVLNdVHPjSxT3npqqUel+3+eNw4TiIbVnwvU
	 1nBbygJRb5WRI84ETlUzJA9qgcVEKGmQj0wRkD/Pw7wVq8fq9UYfLrajSTiiEVVVEgYd5
	 TxzQTpaWOUxvX5SAuV4AuSdzuqFCG77MsgSagdQiBLmfybszcSR+ga1lFjnV2MSdulA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuwTbGW6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8536606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuwTbGW6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80F3C1F0092B;
	Sun,  6 Dec 2026 19:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585758;
	bh=iKOSBARhgRo1G/2qbPU/ZfKRXnA3N3E38jwxRTWQFo4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CuwTbGW6LVCKEMVdkPyrd4ix1aJnq25QlOAvOeihjl6GZ1V1RuIW0W9m5tz3Xza2F
	 rpkLkJ9sF6MFA5dvWn/YuSuCm/+3qAKV9ao1uEHAH7Ew1+wYM2kT58bLINxctZTgSJ
	 ST8f3ltQPwZeyFx4pAlwM3Hm7sgzatBkO6WAogImKYyHnUUW2/hk3rtZ0jhmI+bwgl
	 k8T9PwXfCTh8ggWiIoMdP0UxZgnYLTdqSweIuHmy1qAqFMUC8Q6eiOzHXGdzVCEHEh
	 2kz2TVWXfaBuXRYkb6d5FY8khQPg3PrEllHLbU4q7EJgmRIIwBaY7hHr/tZcErRVVO
	 /kq42mCgNIPKQ==
Message-ID: <sashiko-outbox-252789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/13] perf tests: Create a structure for shell tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206192116.139444-9-irogers@google.com>
References: <20261206192116.139444-1-irogers@google.com>
 <20261206192116.139444-9-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:35:58 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf tests: suite-level needs_mlock overrides per-script
  no_mlock
- [Low] perf test: perf_test__list() ignores subtest descriptions for
  shell suites
--

commit 112e0d5d0bfba54211797b131b05d2dfa19ec925
Author: Jakub Brnak <jbrnak@redhat.com>

perf tests: Create a structure for shell tests

This commit groups shell test scripts located in subdirectories under
tools/perf/tests/shell/ into multi-case test suites, switches script
execution from system() to run_command(), and documents the layout in
tests-scripts.c and perf-test(1).

> diff --git a/tools/perf/tests/tests-scripts.c b/tools/perf/tests/tests-sc=
ripts.c
> index a86b5289f09b1..7d2cddbb97fd0 100644
> --- a/tools/perf/tests/tests-scripts.c
> +++ b/tools/perf/tests/tests-scripts.c

[ ... ]

> +static void append_script_to_suite(int dir_fd, const char *name, char *d=
esc,
> +				   struct test_suite *test_suite, size_t *tc_count)
>  {

[ ... ]

> +	memset(&tests[*tc_count], 0, 2 * sizeof(*tests));
> +	shell_test__requisites(desc, &exclusive, &needs_mlock);
> +	tests[*tc_count].name =3D strdup_check(file_name);
> +	tests[*tc_count].exclusive =3D exclusive;
> +	tests[*tc_count].desc =3D desc;
> +	tests[*tc_count].run_case =3D shell_test__run;
> +	if (needs_mlock)
> +		test_suite->needs_mlock =3D true;
> +
> +	(*tc_count)++;
>  }

[Severity: Low]
Does ORing per-script needs_mlock onto test_suite->needs_mlock discard
(no_mlock) waivers on sibling scripts in the same subdirectory?

If any script in a subdirectory defaults to mlock or is (exclusive) (which
forces needs_mlock in shell_test__requisites()), the whole suite gets
needs_mlock =3D true.

Because requisites__fprintf() and start_test() check needs_mlock at the
suite level, (no_mlock) siblings are falsely reported as (mlock) and
serialized on mlock_budget->lock in unprivileged parallel perf test runs.

Tracking needs_mlock on struct test_case alongside exclusive would avoid
this.

[ ... ]

> +		/* Match single-case suite name to its test case description */
> +		if (cases_count =3D=3D 1)
> +			test_suite->desc =3D strdup_check(test_suite->test_cases[0].desc);
> +		else
> +			test_suite->desc =3D strdup_check(ent->d_name);

[Severity: Low]
Does naming multi-script suites after the subdirectory regress perf test
list and perf test requisites filtering for existing scripts such as those
under shell/coresight/?

Moving script descriptions to subtests means queries like perf test list
"abort entry" now return empty output.  perf_test__list() only matches
against the suite description test_description(*t, -1), unlike
__cmd_test() which also checks each subtest description.

Updating perf_test__list() to match subtest descriptions when the suite
name does not match would keep listing consistent with execution.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206192116.1394=
44-1-irogers@google.com?part=3D8
