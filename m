Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922998;
	b=iFv/rm9nm5Dck8X2K4QmStWNzKi1sS31d2Keauf1oLKqk/nG7RxjeOqaIQ6EdepObt8K
	 ju2Hmg0nlRdlh92y6ubTnPeASgkP5GWHvn3Rq5j9JjLShAkO7GlyEG+pUbLMPlmgz6yQT
	 e+84McsfLGICgYPVGcNnyXTdRVgOFnedx2ik5z7OGw8/am1pfbNmUEPi1TPlKenM9nm7D
	 BtkfNRkib5uCS4G2nbtV7jG1BNGnSTQ9O50P6Q6Xa+xNRdQZ6q7rTtTVi5gnT0QTFrS6z
	 75plhgkfW/Q58rgs6TyO/sLfXBcak/nnxDDj9hI4gVPph5ozbdiFPnlc2Et0JtiwtQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922998;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KSsk5w22b5iTQLuAHb6WMKNLgFBpbSXAXIkKyU5VQNI=;
	b=ZuOv//sE5WwU/klpd1kK59Mk6yKe+n6SsZZl+tBsdAXPrLnUli020yX4CeGMuWkucvGs
	 wiJBhoD3bm3qxIA4wYVCfm9m5rj82nb1GmlKjqa6HvxYMDAxjO394gnLaBnuDnBfVdaS7
	 /ABZUfWfySiL5u3yfxajai8BJm+M+/APHzXJ/sv5yNb3edn14kD7jD7jUoL0wmXhsxqXG
	 yIO2IJB3v8QbfsPUQBz1ene23PxPYcmVNqVUSWWDAHgH/JVe6lVdTxaG45nTPRrJjRnie
	 oRjsMhHNG2R9ofMQCJcTBP7PuZTsJ6iPb9DLhm9BtcnEwtBGVTgmKPyXkYuYGvdExrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUo0Vwq0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7E7606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUo0Vwq0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 018D81F0092B;
	Thu, 10 Dec 2026 17:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922998;
	bh=KSsk5w22b5iTQLuAHb6WMKNLgFBpbSXAXIkKyU5VQNI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EUo0Vwq0pSaNW5N9p8uUcSNMDmbnIxynSguaaM3XpM0/CwRYbw4Nd0NxwGQBQRtgW
	 BtmeFwDghxI9mMcJfDr5BtAFRZMBppfJrS+yL/uBLj3y15arCrpQXWhyJBRQNjfDD1
	 46Dybjco3PP2X5S/tzkt9R13+xhVBig9xQsSk0uQ8byP5GbNEdAJZWuZNnOn745x4Y
	 n2gkR2e4TDfXcOaaVYPsBW+N+ZBmvHsfWw9Rr0N5Y4W6guYAbXrfsBvN4MkF5/XWmy
	 G1Q4fWNr4UNaj/pxnW0ge8Nu2amz4spq3+UdVKD5fQ8HkUgrwjTSOowTDic1yXC4wJ
	 EWP54DbXon45w==
Message-ID: <sashiko-outbox-261725@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/9] perf tests data: Verify buildid-list with-hits
 filtering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210170449.13260-6-acme@kernel.org>
References: <20261210170449.13260-1-acme@kernel.org>
 <20261210170449.13260-6-acme@kernel.org>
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
Date: Thu, 10 Dec 2026 17:16:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf tests: test_buildid_list_hits() keeps build-id-less rows
  in full_paths
--

commit 84c4f2adafe9b44613e0e82bbed3b81c3ddbeaf8
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf tests data: Verify buildid-list with-hits filtering

This commit adds test_buildid_list_hits() to data_pipeline.sh to inject a
build-id table with perf inject --buildid-all and check that perf
buildid-list -H keeps sampled DSOs while filtering out unhit mapped DSOs.

> diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/s=
hell/data_pipeline.sh
> index ffc7afa86d911..f0c7cef3a5c0b 100755
> --- a/tools/perf/tests/shell/data_pipeline.sh
> +++ b/tools/perf/tests/shell/data_pipeline.sh

[ ... ]

> @@ -142,6 +157,100 @@ test_buildid_cache_purge_all() {

[ ... ]

> +	has_path "${full}" "${perf_bin}" ||
> +		{ fail "hits: ${perf_bin} not in the full list"; return; }
> +	has_path "${hits}" "${perf_bin}" ||
> +		{ fail "hits: ${perf_bin} not in the --with-hits list"; return; }
> +
> +	# -H prints DSOs that were sampled but have no build id with the id
> +	# column empty, i.e. the row starts with spaces; the injected
> +	# table omits them, so only rows starting with the id count below.
> +	# Paths are the rest of the line after the id column, as they may
> +	# contain spaces.
> +	# comm -13 keeps the full-list paths that the --with-hits list does
> +	# not have: mapped DSOs without samples.
> +	awk '
> +		{
> +			line =3D $0
> +			if (line ~ /^ /)
> +				sub(/^[[:space:]]+/, "", line)
> +			else
> +				sub(/^[^[:space:]]+[[:space:]]+/, "", line)
> +			print line
> +		}
> +	' "${full}" | sort > "${full_paths}"
> +	awk '
> +		/^ / { next }
> +		{ sub(/^[^[:space:]]+[[:space:]]+/, ""); print }
> +	' "${hits}" | sort > "${hits_paths}"

[Severity: Medium]
Should the full_paths awk filter also skip space-prefixed rows like
hits_paths does?

If write_build_id() fails during perf inject --buildid-all,
perf_header__adds_write() clears HEADER_BUILD_ID and exits 0.
perf_session__list_build_ids() then falls back to with_hits =3D true, so
full.txt and hits.txt get identical space-prefixed rows with no build ids.

Because full_paths keeps those rows while hits_paths drops them, comm -13
reports unhit entries from identical inputs, comm -23 passes against empty
files, and has_path() accepts the build-id-less perf_bin row.  With two or
more sampled DSOs, the test silently passes without any filtering.

Skipping /^ / rows when building full_paths and checking buildid_for_path()
for perf_bin would avoid this false pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210170449.1326=
0-1-acme@kernel.org?part=3D5
