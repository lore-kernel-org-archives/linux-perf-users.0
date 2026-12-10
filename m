Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923105;
	b=nYBWnzuC0TvybqZFoEJY+pizms9QKQSd/iR2ixGAoQtqMDUzcSV5IDqEt2Oz5ptT0ZXg
	 p3s5vZkL2s2mRNqGfbLQSf0xb7vrBZ0VlJZVL2T9G5BqocWxGWvOiLnrqc6thcofsjhFk
	 Vx2hSb6NqqYIcmtHWdZeo7OjRaR4SJ7BCk/QsNNooqURKKfhsMa7s9CViiYX4cNvQCzAr
	 EeXA6DMvhPe1Ax2RMCJYrlkLz2MFF705lai2s1HMhxd/2nccQQSHzqQV5Jbt+NSsMdbuT
	 /2Jl7nZRh9JXeSaltk82QxGBtYcZ0hoQXamVQaXRUUN1c0/oBtW6cI6o27JfpNEiSWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923105;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iopb6b/xLILG7csjeYen8TDKwuGUUykCzKNAr1rkcAU=;
	b=ghuOWd7/Fq1Eq2Jrnu4OEPI/YFDy1tJRl8pq/q5DB55dWyxwQW+M0WkHZhBI5/NdzgnS
	 O1kyUuaP8aGbBBVhM/8MoRmwUem9fCmdBYRGYTMe5/m3wclGsXxaTLM6dw6mTCJA+yAyM
	 H//fn2fFEb9njjh0dg1BLj6puRmpyGfNQFD2HQSbiOYRqMXi8xcqWqVoDx2oougcOUk+o
	 s4pj3gCCtpNG2ZHlfhDcRVzpMaJR924O29zHZ4nZMvg/NECrhn2+dN904wq9nS47w1NBi
	 ISt46zxCrZo6ruROZY4/qntPRI1E5nY0Txw7XzW9qAXyl3zLO9zoaJT8bmH+RYYiU/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPkVaJ1D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED019606A32E
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPkVaJ1D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B14E1F0092B;
	Thu, 10 Dec 2026 17:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923104;
	bh=iopb6b/xLILG7csjeYen8TDKwuGUUykCzKNAr1rkcAU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JPkVaJ1DxE0jNNfaKcV57T/NNQTJYrGSSwMLFprdTZN8rUrrooytBMOnnNLSKv5gw
	 YT4a+D13eocLchrzHmT7/eCseKIwrkPQ7m+3DBsFtXeMYr+z3Qm54I9FvaKg82tRdk
	 q02t/o6aej7Vma0oQyk3FwjDscVtqU6/j5iBYe120NdCUvMmfZQl9H4XL2wbbIGT5S
	 WoxY97xcW9i7PFuOLJQnSdeRQ3tlmirjryKu2NSK5ZcHvAFTFbrm8rxJ5h5x9ftpsD
	 W/iKKY7QQ5CkFep3r8nLlmao1FqRke5iamGqANNJx9Pkwc5mePOujxuO3dx8H5mZRq
	 nvHoFjtJdqOhw==
Message-ID: <sashiko-outbox-261727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 9/9] perf tests: Check perf list options
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210170449.13260-10-acme@kernel.org>
References: <20261210170449.13260-1-acme@kernel.org>
 <20261210170449.13260-10-acme@kernel.org>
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
Date: Thu, 10 Dec 2026 17:18:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf tests: test_list_options() masks perf list failures and
  skips as pass
--

commit af7dade6258771750ef831d68e366366ddb3c276
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf tests: Check perf list options

This commit adds a test_list_options() subtest to
tools/perf/tests/shell/list.sh to verify the --unit, --details, and
--deprecated options of perf list.  It also runs the python setup for
test_list_json() in a subshell so only that subtest is skipped when
python is missing.

> diff --git a/tools/perf/tests/shell/list.sh b/tools/perf/tests/shell/list=
.sh
> index d4a0b04154d63..ddd522f117c3c 100755
> --- a/tools/perf/tests/shell/list.sh
> +++ b/tools/perf/tests/shell/list.sh

[ ... ]

> @@ -26,11 +29,109 @@ test_list_json() {

[ ... ]

> +  if [ "${rc}" -eq 2 ]; then
> +    echo "[Skip] json: python not available"
> +    return 0
> +  fi

[ ... ]

> +test_list_options() {

[ ... ]

> +  if ! perf list --no-desc > "${plain}" 2>/dev/null || [ ! -s "${plain}"=
 ]; then
> +    echo "[Skip] list: perf list produced no events"
> +    return 0
> +  fi
> +  perf list --no-desc --deprecated > "${deprecated}" 2>/dev/null ||
> +    { echo "[Fail] list: perf list --deprecated failed"; return 1; }
> +  if ! perf list --no-desc > "${dir}/plain2.txt" 2>/dev/null ||
> +     [ ! -s "${dir}/plain2.txt" ]; then
> +    echo "[Fail] list: perf list failed"
> +    return 1
> +  fi

[Severity: Medium]
Does this mask a failing perf list --no-desc as a pass?

If perf list --no-desc exits non-zero (for example due to an option parsing
regression or a crash), the || check treats it the same as an empty listing
and returns 0, skipping all option checks instead of failing like the
second perf list --no-desc call for plain2.txt right below it.

Both test_list_options() and test_list_json() also return 0 on skip while
the script always ends with exit 0.  Because shell_test__run() in
tools/perf/tests/tests-scripts.c requires exit status 2 for TEST_SKIP, a
run where all subtests skip is reported as TEST_OK.

Checking the exit status of perf list --no-desc separately from empty
output and exiting 2 when every subtest skips would avoid both false
passes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210170449.1326=
0-1-acme@kernel.org?part=3D9
