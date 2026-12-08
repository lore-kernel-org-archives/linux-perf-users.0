Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694542;
	b=cmpYTwGUnJ1/F2HhUaXAX3tueHTYVfsfpR6ST44OkD2pIM0kafh0nL/zhexeeaB2LyMn
	 ELCaH/hprUfWF9Hps+e/ogvBCBbYApamHnjEkU7riDxey2XzZRh6sTdii2weM/dh+BAhn
	 I3x2zzclsu/tq+XXrv+/+u2pk2erP01Aj2RFkaOMtfbSjqfQXzN3wm6Kw6eA3GTfjimGD
	 /tvXdGFFiSRDgZ0Ii++1aqhGpsIKopxKqYY1k9i89rviJRcOXWB2QxSbOkw1G3WQ55GOo
	 rLxPFNdBlQwEQjkK+zvX5rFHMpgxpmigMd60GUn00uxghdCOnb7WPnN5x/A+GCURIHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694542;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i/EMzMkFw6X0cbL524D01ELuIPLrwyq/ZIZ1ft4SIL8=;
	b=QA8WiF8nmLdmyMZO5xVkz+5nHIc3rh/dOoKJrgcNsbjBVUQrC/mfRYSUcuR1dMUFnpy2
	 0IKZGzrq7+99tAQp1OdJhOpBEDm1izscTCwBbTVfF4wXhV0o1hFFO7ZjqzfVeuB7kXzzg
	 0sAoNqhYnQTQOYxF3RiLGxESsLTaxQP+znuq30pIZ12VesYAmyRo6UI80C4pnI8w7w+Ga
	 MOrztOBvbmw5G7U3lO2PYv1V9+IU/vfxWnJpUHstN0gF40USmBGGYwnciaTOhoVSNNwtv
	 cgdnvL9+Ixobj/FtTDb6SsI4A24B6UOt0g4OloS3HYcb7l+ne/IlW2oD52hSc4Z5J4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpesYE7x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2274E606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 01:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpesYE7x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E17141F00936;
	Tue,  8 Dec 2026 01:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694542;
	bh=i/EMzMkFw6X0cbL524D01ELuIPLrwyq/ZIZ1ft4SIL8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YpesYE7xvPL08o6NpuGZq4/GVsUDsYpt13x7iqML5KwAn72D26dbasA94JQS8+cJ1
	 nkFG6hVqiybbukJ08LcCipHeDAt/MUr3rph2PGEknjbwH7SvDSb2y/xp7i+2iqv0Kp
	 L4DEp9KwHRmiUuZIg0E1VnO1WxZEcClSw15aJHWcqh9kzKpRyyyRc9u/yPZvdDB7Zl
	 cgz9bsHypTeXE8mcRY+cDOEGwcMS9z8c4RXRku8bzpuXt/gi2lps8qRCjamIn4Xwlb
	 AmocHgVNjNVZ+IfbvhlL1D9oxCWyztuGnpbyesXCyH2COryDmkswK92Qx5jFU/C0jH
	 lKZtwy9qeWW0g==
Message-ID: <sashiko-outbox-255559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 7/8] perf tests data: Override injected build ids
 from a list
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208011743.17148-8-acme@kernel.org>
References: <20261208011743.17148-1-acme@kernel.org>
 <20261208011743.17148-8-acme@kernel.org>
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
Date: Tue, 08 Dec 2026 01:49:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] perf tests: test_inject_known_build_ids() hardcodes 40-char
  SHA-1 build ID
- [Low] perf tests: leak workdir on mkdir failure before trap in
  data_pipeline.sh
- [Low] perf tests: test_inject_known_build_ids() masks build-id
  truncation bug
--

commit 7d485f42668db19f607ddd724a21a00344fcaa5a
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf tests data: Override injected build ids from a list

This commit adds test_inject_known_build_ids() to data_pipeline.sh to verify
that perf inject --known-build-ids overrides a binary's real build ID with
one read from a file.

> diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/s=
hell/data_pipeline.sh
> index 63eafc63d4655..c4a8ae3e3356c 100755
> --- a/tools/perf/tests/shell/data_pipeline.sh
> +++ b/tools/perf/tests/shell/data_pipeline.sh
> @@ -288,6 +288,54 @@ test_inject_build_ids() {
>  	echo "Inject build ids into a recording [Success]"
>  }
> =20
> +test_inject_known_build_ids() {
> +	echo "Override injected build ids from a list"
> +	local dir=3D"${workdir}/known"
> +	local cache=3D"${dir}/cache"
> +	local data=3D"${dir}/d.data"
> +	local plain=3D"${dir}/plain.data"
> +	local known=3D"${dir}/known.data"
> +	local list=3D"${dir}/build-ids.txt"
> +	# Use a 10 byte id so the test does not depend on how longer ids in
> +	# the list are truncated by --known-build-ids.  Matching it proves
> +	# the mapping replaced the recorded 20 byte build id.
> +	local fake=3D"0123456789abcdef0123"

[Severity: Low]
Does using a 10-byte fake build ID here mask a truncation bug in
--known-build-ids?

perf-inject.txt documents --known-build-ids as accepting build-id and path
pairs such as those from perf buildid-list (16-byte or 20-byte IDs).  The
truncation to 10 bytes comes from a bug introduced by commit d9f2ecbc5e47
("perf dso: Move build_id to dso_id") in
perf_inject__lookup_known_build_id(), which clamps the hex character length
bid_len against the byte array size sizeof(bid.data):

tools/perf/builtin-inject.c:perf_inject__lookup_known_build_id() {
	...
		bid_len =3D dso_name - pos->s;
		if (bid_len > sizeof(bid.data))
			bid_len =3D sizeof(bid.data);
	...
}

Working around this with a 10-byte fake ID leaves standard 16-byte and
20-byte build IDs without test coverage and makes the comment describe an
accidental regression as expected behavior.

[ ... ]

> +	real_id=3D$(perf --buildid-dir "${cache}" buildid-list -i "${plain}" |
> +		  awk -v p=3D"${perf_bin}" '$2 =3D=3D p { print $1 }')
> +	if [[ ! "${real_id}" =3D~ ^[0-9a-f]{40}$ ]]; then
> +		fail "known: cannot resolve the real build id of ${perf_bin}"
> +		return
> +	fi

[Severity: Low]
Will this check fail when perf is linked with a non-20-byte ELF build ID?

perf preserves the actual ELF note build-id length in elf_read_build_id(),
so binaries linked with lld's default 8-byte fast hash or a 16-byte
MD5/UUID build ID produce 16 or 32 hex characters here and trigger a
spurious test failure.  Matching variable-length hex build IDs and checking
[ "${real_id}" !=3D "${fake}" ] would avoid false failures while still
verifying the replacement.

[ ... ]

> @@ -338,6 +386,7 @@ test_buildid_cache_purge_all
>  test_buildid_list_hits
>  test_buildid_list_kernel_maps
>  test_inject_build_ids
> +test_inject_known_build_ids
> =20
>  cleanup
>  exit ${err}

[Severity: Low]
Can data_pipeline.sh leak workdir under /tmp if mkdir fails or a signal
arrives during script startup?

Earlier in this series, commit "perf tests data: Archive a userspace
workload recording" creates workdir and runs mkdir before installing the
cleanup trap:

tools/perf/tests/shell/data_pipeline.sh:
	workdir=3D$(mktemp -d /tmp/__perf_test.data_pipeline.XXXXXX) || exit 2
	...
	export HOME=3D"${workdir}/home"
	mkdir -p "${HOME}" || exit 2
	...
	trap trap_cleanup EXIT TERM INT

If mkdir fails, the script exits immediately and leaves the temporary
directory behind under /tmp.  Registering the trap right after mktemp -d
would ensure workdir is always removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208011743.1714=
8-1-acme@kernel.org?part=3D7
