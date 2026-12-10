Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924925;
	b=sGX5gJ5V1wAt8cKxDUCEnWBwZb1ZjBREG86Bp0WeR1wsJ4pg5XbdyldQN+n7r1P+atLH
	 CnXFdszE4sMZKAFKv3Hw3xTeNkiU89Fq9Wk91W9Q3G4CzAbTglk4o/fiUMRQdGvs2shm1
	 7ddHW4F683SvObLMoHCfsc7aHVJWXxBE6ObDx8vKudkGY8crYBqbc36+jII3i9XUxJZ/+
	 oC4XFUuuHYdc2XXo8EDrOdIIO2cvl8uRyCSoqFwFyJazxDko0vbKnrYrqk+W7zDOm6nCZ
	 WZ5XWfaO4dF/e5e2ww0zT7sMPt1yPfTk388A+L8sv70Yo9pYQrwxytjybOBreIQb7VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oCsuI1ZgBnBtOav+9Uco/HkojPloaYESGuifgxEfSh8=;
	b=ltVa82yclO/j4lmSSxKxOgXL/lC//lPS8f57NWnlpLCRDmtYmt9fQJkVA3n88tTHZLk2
	 mcEEJK0wu95ItnyiP4Yl3z4Ach4N/a/8WTEpH/zOkHwX/OtdE+SIm0iNRkXQEvKDCuKBu
	 3aa03uhPUMUB4UOlTDj3JHUmp/PDZC6IoJOQOwqkZzYglv0XS13p4SOifG7mIaSrKW+s6
	 CiJgK+oX4Z80fKTCWVIKG+3P/Gja7UlmYEd0VXRqp+Bda8xfPMGkn9GvW0siNqyTlreeJ
	 PfZ/B4vBnElQfmEURDnRhSxWQZErKoHQXGExngHSaLnJrbrNRGP2MiUcQON8BUUxAXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKun0miU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6765F606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKun0miU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE9921F0092B;
	Thu, 10 Dec 2026 17:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924925;
	bh=oCsuI1ZgBnBtOav+9Uco/HkojPloaYESGuifgxEfSh8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KKun0miUDgxwVQVYYPGnjFP66wHC6xWXgwQNluHtbRmuUTSe3XeJUTfrhNV/FrkXa
	 ZGgEc8dHSFU8gnpYITI39CVAdoAvcyOsn1e8uku0/+KFsCPZsFycBZiQtPvJoyWJz1
	 HQAE+T//8llWjil4jbjyJd5+mV1P1HQUyOqn5Fkg5Dit5S+CmGOCtjrHeoB7bG3YH/
	 QTruqTnt/hj0mVKVkWR1CuNx1hAneccocfuYEXcXtQzim2rCaBdDf6NoJLe075skFa
	 JOaU6fHwlLyI0+G80hZJQQU8vpvvtOE28IjyYeysdQnQ3sB6iMV9OKZQp3MsxFhbRH
	 n8tcNm9oWYerw==
Message-ID: <sashiko-outbox-261778@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/9] perf tests data: Verify buildid-list with-hits
 filtering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210173949.23322-6-acme@kernel.org>
References: <20261210173949.23322-1-acme@kernel.org>
 <20261210173949.23322-6-acme@kernel.org>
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
Date: Thu, 10 Dec 2026 17:48:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf tests: test_buildid_list_hits() misses build-id check on
  --with-hits
--

commit ae6700e0714c46cba06b918f5c0b738f255a467f
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf tests data: Verify buildid-list with-hits filtering

This commit adds test_buildid_list_hits() to data_pipeline.sh to inject
build ids for all mapped DSOs and verify that perf buildid-list
--with-hits keeps sampled DSOs while filtering out unsampled ones.

> diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/s=
hell/data_pipeline.sh
> index ffc7afa86d911..cbf5b69c90a63 100755
> --- a/tools/perf/tests/shell/data_pipeline.sh
> +++ b/tools/perf/tests/shell/data_pipeline.sh

[ ... ]

> @@ -142,6 +157,95 @@ test_buildid_cache_purge_all() {
>  	echo "Purge an isolated build-id cache [Success]"
>  }
> =20
> +test_buildid_list_hits() {

[ ... ]

> +	has_path "${full}" "${perf_bin}" ||
> +		{ fail "hits: ${perf_bin} not in the full list"; return; }
> +	has_path "${hits}" "${perf_bin}" ||
> +		{ fail "hits: ${perf_bin} not in the --with-hits list"; return; }
> +	[ -n "$(buildid_for_path "${perf_bin}" < "${full}")" ] ||
> +		{ fail "hits: ${perf_bin} has no build id in the full list"; return; }

[Severity: Medium]
Should test_buildid_list_hits() also check buildid_for_path "${perf_bin}"
against "${hits}"?

has_path() matches rows with leading spaces, so it still passes if perf
buildid-list -H outputs "${perf_bin}" without a build id.  The awk
commands below then skip every id-less row when building "${hits_paths}"
and "${dir}/hits.ids".

If perf buildid-list -H drops build ids, both files end up empty.
comm -13 then puts all of "${full_paths}" into "${unhit}" even when
--with-hits failed to filter out unsampled DSOs, and both comm -23 checks
pass vacuously.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210173949.2332=
2-1-acme@kernel.org?part=3D5
