Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694265;
	b=CBhDApudSJAbXcR3nSsNjlfglzHx+3C7rKRvdCyBD2iDKfxCx3nhFY47jt0xlobZMRxU
	 /wEs5aR702xwv6R2l1gtpeS0M9+4AO+0/QiKzWjrEnvAol9cmdhp/8Xvt9cbipoASZJW8
	 zSsRIt2mOLJzDcvo0EfGMhtnWZ9+EME70kBnpcY3+obPW13Vg+Kr9Y869KM5ww1QjZY4L
	 IkuNLhGo0H7UAeEsyrx6AEWUvOLwlc2qQEqA64/MG9SkLXZU6JaHfMTXI9JoMfeMc1vru
	 ewTqmUr2b9x41MCA7OIUKgQrlphqJrb4cY3lAiG/QgOcU6KWBfIMADDotfgyicj6f1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KHU07ZSx7TTJgYkj161yPteOWfLLDeIiVztldeYF4k4=;
	b=PGYUVZi4iMuoMHKBG/cXeR6/9BXZAxSVA3CD0tDrEQvl+pF7KlfuoDNwvCbnbQPTtnuJ
	 L18yOGY8+u3aqeouRlLQjEZRL7E0IKFryRv1cTiKm3EEXyn4xodzyYRlVZXlOfGkYqWvU
	 WQsLlEtO6E/IRFVTXeafEGckJsKZL9MQmAwRghfZareO+UGffPV33yKRIuTJQ5MxZavXI
	 wY7X/v6GrzVHMWo4b06pVsfDMYewwiOOJ4/7IdjOtSrgR475EssLNoiCYUgMzmx3ZtSJt
	 jwDX2rwa7QijCsFZ+Z7E5FDZsHSsFVLTjgz6jQ8zp9eM5sZduOc8UdiKBtfIOFYHSpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCXKPZ9h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09107606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 01:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCXKPZ9h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C78DF1F00936;
	Tue,  8 Dec 2026 01:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694264;
	bh=KHU07ZSx7TTJgYkj161yPteOWfLLDeIiVztldeYF4k4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RCXKPZ9hp2EtgtzF0ugL+r1/DoVcgV14brKyxvg9QXUY+/qEtsLHZcyewvAm4kvVh
	 y9zGjLgFjKoaPc0BeDhAS8ZC4pJI/br74fXXV/3q5yk+mN/PBOUHPpStYPVMfnLl6Y
	 sbxuVWIAOHb7K1mHgoELzVIHbNOzocJDSZIIl6VP1VVBisqBXyoRkAQXLMiZKF1paa
	 lNBrZYVI3rB8Wlx84dATx0pHY8suckGbqt2keDtwfMxf7DCz2AsGe2qbik3eraqyEc
	 jvBanErat5PIFwN4L6YBVFez0lDYv5JgXt3hfnmN4LrLKxjZri0Lkj0povm15JB3br
	 2PX7ohpr/g12A==
Message-ID: <sashiko-outbox-255550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 4/8] perf tests data: Verify buildid-list with-hits
 filtering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208011743.17148-5-acme@kernel.org>
References: <20261208011743.17148-1-acme@kernel.org>
 <20261208011743.17148-5-acme@kernel.org>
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
Date: Tue, 08 Dec 2026 01:44:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf tests: unfiltered blank build-id lines break
  test_buildid_list_hits()
- [Low] perf tests: test_buildid_list_hits() hard-fails when only one
  DSO is mapped
--

commit 8e81d1d09a2d88155801eeb46d4e3696081bf3cd
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf tests data: Verify buildid-list with-hits filtering

This commit adds test_buildid_list_hits() to
tools/perf/tests/shell/data_pipeline.sh to verify perf buildid-list
--with-hits filtering against a full --buildid-all table.

> diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/s=
hell/data_pipeline.sh
> index 46fa843dc43e5..11dcf30422518 100755
> --- a/tools/perf/tests/shell/data_pipeline.sh
> +++ b/tools/perf/tests/shell/data_pipeline.sh

[ ... ]

> @@ -119,6 +123,69 @@ test_buildid_cache_purge_all() {
>  	echo "Purge an isolated build-id cache [Success]"
>  }
> =20
> +test_buildid_list_hits() {

[ ... ]

> +	# comm -13 keeps the full-list paths that the --with-hits list does
> +	# not have: mapped DSOs without samples.
> +	awk '{ print $2 }' "${full}" | sort > "${full_paths}"
> +	awk '{ print $2 }' "${hits}" | sort > "${hits_paths}"
> +	comm -13 "${hits_paths}" "${full_paths}" > "${unhit}"
> +	if [ ! -s "${unhit}" ]; then
> +		fail "hits: no mapped DSO without samples"
> +		return
> +	fi

[Severity: Low]
Can this fail spuriously when only one DSO with a build id is mapped?

With -e task-clock:u, record__synthesize() skips kernel and module mmaps.
In a static perf build on a kernel without a build-id-bearing vDSO (for
example with vdso=3D0), perf test -w noploop only records perf_bin, leaving
unhit empty.  Should this skip when full_paths has fewer than two entries?

[ ... ]

> +	# The build ids in the --with-hits listing must be the ones from
> +	# the full listing.
> +	awk '{ print $1, $2 }' "${full}" | sort > "${dir}/full.ids"
> +	awk '{ print $1, $2 }' "${hits}" | sort > "${dir}/hits.ids"
> +	if comm -23 "${dir}/hits.ids" "${dir}/full.ids" | grep -q .; then
> +		fail "hits: --with-hits reported a different build id"
> +		return
> +	fi

[Severity: Low]
Can blank build-id lines in hits.txt trigger a false build-id mismatch
here?

perf inject --buildid-all skips DSOs without a build id in
machine__write_buildid_table_cb(), so full.txt omits them.  With -H,
dsos__fprintf_buildid_cb() still prints any sampled DSO lacking a build id
(such as a library built without --build-id) with leading spaces.

awk '{ print $1, $2 }' then shifts the path into $1 with an empty $2 in
hits.ids (and awk '{ print $2 }' above turns the line into an empty entry
in hits_paths), causing comm -23 to fail.  Filtering leading-space lines
from hits.txt, as perf-archive.sh does with grep -v "^ ", would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208011743.1714=
8-1-acme@kernel.org?part=3D4
