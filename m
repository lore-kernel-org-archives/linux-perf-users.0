Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693860;
	b=Z3pgmzGt3HkPWiq7can039qO0SCgVG2Bw1ADsbXmTjPNnyZiY6nhvToJ23qZAGL/xWVL
	 IlZqPXpIpR1DNTDtyxBDcsUPxMn7crCozl569Wu+pyBjqZgwGD2RAhf5j7IVkBzWdEzM9
	 +FiyDyanoRgA94dh4ths81lA8978m9l1lzyh8hpJwXeLFNIZZbp18nIAHy68sGHFMbwb1
	 9IizDoghIpN8hzJ2ko9VZJZlOJs/euNwQXAkVFu8iX8FqWGxaHA/f9+hpJcXrxzNO00KF
	 k2dvbPdIyV+Zs7oK8RqULHXfyDTzJjvqWi7ojVps7RSLD63AVC6MBg70pJEcwOrR5Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693860;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y3LRYIx0aeC/VYzsXbbK/8S8MqblhtcxM7LNr84TEIo=;
	b=ILp0M3mKdZVcN55dOZSz07mqvRG0BQ6KdGVrwrlBaZnTkWSvQTsUInR0iGYNZPl9l0dV
	 x4raUltSzM4JXfYfObWMPT7bI15J7eVJ5FIWQ5n8zWRAlRHCvkdTEViUcP1cpYzZLg8kR
	 N1cs++iE7ZwvZ8BMm9xay63L4Tr1d+J+OU/yRIwv6pVizcaDPDPxfszck+3Qyyhc/MXZ4
	 /GGg6PKmMXZ35LKFej4v2kmKxaomYlG+ehvvzLSah1Jw7aQiXsKY49HYGJJ9hvQ/8EXE8
	 jBJtnXliei+0cMmUYT6baqEQkgaqyiGxJuqZB/i6P8AfvcQBC+uCWZoIKUaq55FBcFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWp42D47;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39959606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 01:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWp42D47
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02E7A1F00936;
	Tue,  8 Dec 2026 01:37:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693860;
	bh=y3LRYIx0aeC/VYzsXbbK/8S8MqblhtcxM7LNr84TEIo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LWp42D47AculMwDKOLF0j9QMb5EVqP/Z11uLeodK+b6MTXlSXsUxo9GiC2aXccWKQ
	 dzYd8dYTzNAGnvXRdDN8mJ6A578e3vpHLGvpSYgvJqVj+5BgrZUc+oyJ70MHJIOuhQ
	 U6VN6UgMgTWb8YrXyI9vY1RAYitYX60f8j6YetpJxmrg01knxVfuPgzSl3O8HunqoC
	 gkCKKcoKy1U3tBl/BM4+wblYchy7GK65f9kLMU/IRyS7mnzAFhtIgA5rVdcHFJ+WdS
	 WnvHS07goXbXm8kEtrRwu8+gRvYiMlsVaTmxdZS5gSeAYXprSyc5SlU4jZROv5ybJH
	 LFXwnIVOVL7Lg==
Message-ID: <sashiko-outbox-255528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 6/8] perf tests data: Inject build ids into a
 recording
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208011743.17148-7-acme@kernel.org>
References: <20261208011743.17148-1-acme@kernel.org>
 <20261208011743.17148-7-acme@kernel.org>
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
Date: Tue, 08 Dec 2026 01:37:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf tests: test_inject_build_ids() hardcodes 40-char SHA-1
  build IDs
- [Low] perf tests: unchecked perf report exit status in
  test_inject_build_ids()
--

commit b9963f278c17fc415e5dad1e4d58d1b19f248426
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf tests data: Inject build ids into a recording

This commit adds test_inject_build_ids() to data_pipeline.sh to record
without build ids, run perf inject -b, and verify that the output contains
a build-id table and the workload's build id.

> diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/s=
hell/data_pipeline.sh
> index d33a42abaa235..63eafc63d4655 100755
> --- a/tools/perf/tests/shell/data_pipeline.sh
> +++ b/tools/perf/tests/shell/data_pipeline.sh
> @@ -228,6 +228,66 @@ test_buildid_list_kernel_maps() {
>  	echo "Check buildid-list --kernel-maps [Success]"
>  }
> =20
> +test_inject_build_ids() {

[ ... ]

> +	if [[ "${in_id}" =3D~ ^[0-9a-f]{40}$ ]]; then
> +		fail "inject: ${perf_bin} already has a build id in the recording"
> +		return
> +	fi
> +
> +	perf --buildid-dir "${cache}" inject -b -i "${data}" -o "${inj}" \
> +		2>/dev/null ||
> +		{ fail "inject: perf inject -b failed"; return; }
> +
> +	out_id=3D$(perf --buildid-dir "${cache}" buildid-list -i "${inj}" |
> +		 awk -v p=3D"${perf_bin}" '$2 =3D=3D p { print $1 }')
> +	if [[ ! "${out_id}" =3D~ ^[0-9a-f]{40}$ ]]; then
> +		fail "inject: ${perf_bin} has no build id in the output"
> +		return
> +	fi

[Severity: Medium]
Can this fail when the perf binary is linked with a non-40-character build
id?

tools/perf does not force --build-id=3Dsha1, and perf supports shorter build
ids such as ld.lld's 16-hex-char default or 32-hex-char md5.  On those
builds, the 40-char regex on out_id falsely fails the test, and the same
regex on in_id above misses a shorter build id leaking into d.data.

For build ids longer than 20 bytes (such as --build-id=3Dsha256),
elf_read_build_id() truncates the id to 20 bytes while readelf -n prints
the full string, so the later out_id !=3D real_id check also fails.
Accepting shorter hex ids and comparing the prefix of real_id avoids this.

> +
> +	if perf report --header-only -i "${inj}" 2>/dev/null |
> +	   grep -q 'missing features:.*BUILD_ID'; then
> +		fail "inject: the output has no build-id table"
> +		return
> +	fi

[Severity: Low]
Will a failing perf report --header-only silently pass this check?

data_pipeline.sh does not enable pipefail, so if perf report fails and
writes nothing to stdout, grep -q exits 1 and the test treats the build-id
table as present.  Capturing the perf report output and checking its exit
status before grepping would avoid masking command failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208011743.1714=
8-1-acme@kernel.org?part=3D6
