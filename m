Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855841;
	b=4VSdyNVpkrhXAzGTmcuwSvboh7PQFEIXcC7geOttiqdTdF9yluFy76u2HU0ycXyif7za
	 YY30kkwmWKBXnKbH1At2nnygtwusXwCWd/v3Lu4TL1WQgwiBS+UUURO1FZeVtpXZkRFIn
	 bCOzGRcwqSv6KdUitYXUxdsC8FFOnvFG0UG/lYyHe/cuKazcFLju0CxHAYtm5CFw48ENE
	 UuvXVY06aTk50AOZhj5+TnKa4/nV14bP64ikrrBUvndgoXqg71VXL+6YkO/Al5DoEZ3RI
	 hUPLnHM4hrRTFUShZqXcb0EFn+6rL9LiEFShOJeiGC+ChFDY1ARzXnjkdE/N2teAWGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OMbOkS4VmLNuoBnDnEhUa2wI5WBJEUi+9W0dBpHoEQs=;
	b=l1ztpPb/yEUZs83zOVUdBxCBB33/64tDfto/wuYSz7mjsYeXciCM9erxEGnLzTQYM++P
	 bmenPM9yt8bltizSIIX0dcns1jQIYRMYEVzTruyZXzmJiA31CsBOujiHSdUnPUnJxXTTn
	 brG1xMsNJel45i2H7STUQvOUCqTf9xoHOsVFbjH3bWs0sUMCFEp4tMcDJw4rmbZ0EaKjN
	 ukyaI/7zJZkhcAvmAs4mI6ryYfL4tzlt5XAnENYlIIR/gy7wt8OjWQ0s3dbBfjmfU6Kma
	 IdLAnEXNfe7HsbdjicQN9snv0CNbpzPX2RoQ/uzB92DAjfwnc6q8vt2X3EviJ/3X0HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nz/8lCMm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8173606A327
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 22:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nz/8lCMm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 610B21F00A10;
	Wed,  9 Dec 2026 22:37:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855841;
	bh=OMbOkS4VmLNuoBnDnEhUa2wI5WBJEUi+9W0dBpHoEQs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nz/8lCMmE/NpGrhhAKvrCZFtfgRXTOxwejQr8XvPBe0e+Q71sLJOFs0uZcn7hKfqt
	 YzGM9V+vxhR534FWZSP5quKha5iP2a1AB8uEgCcyseAotMjZy1cS616DVLV4eeqXyj
	 lg4GyFQnN4ygg+sf6EZcUaSJQmpOeiHuGW8jZTj8oAxFgY9rQ38ZkWUu43g2FUHFTy
	 S8eN6Ms9syo+FgciDWK/8klern6lLiBeexqUpQRWaLqgCw0TIjDF2/iY3zXvIgpAb2
	 Ltm/j0N4Me8Ike5ez5n8xd20A2nXjcU7WHdUn1UqBtWvniM5sbHhrsVEBdDpaJ/g2l
	 WGXDp0XraHBUg==
Message-ID: <sashiko-outbox-259808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/8] perf tests data: Inject build ids into a
 recording
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261209222838.8086-7-acme@kernel.org>
References: <20261209222838.8086-1-acme@kernel.org>
 <20261209222838.8086-7-acme@kernel.org>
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
Date: Wed, 09 Dec 2026 22:37:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf tests: weak build-id prefix match in
  test_inject_build_ids()
- [Low] perf tests: locale-dependent readelf parsing in
  test_inject_build_ids()
--

commit 4930180b30985b7daf0bcc85f9e711b3cdaf5b4f
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf tests data: Inject build ids into a recording

This commit adds a shell test case to data_pipeline.sh that records a
workload without build ids, injects them with perf inject -b, and checks
the resulting build-id table against the ELF note.

> diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/s=
hell/data_pipeline.sh
> index 2336de3bfcfe5..7b3494bcdcfb5 100755
> --- a/tools/perf/tests/shell/data_pipeline.sh
> +++ b/tools/perf/tests/shell/data_pipeline.sh
> @@ -255,6 +255,73 @@ test_buildid_list_kernel_maps() {
>  	echo "Check buildid-list --kernel-maps [Success]"
>  }
> =20
> +test_inject_build_ids() {

[ ... ]

> +	if command -v readelf >/dev/null; then
> +		real_id=3D$(readelf -n "${perf_bin}" 2>/dev/null |
> +			  awk '/Build ID:/ { print $3 }')

[Severity: Low]
Does this readelf call need LC_ALL=3DC?  Under a non-English locale, GNU
binutils readelf translates the "Build ID:" label, leaving real_id empty
so the ELF build-id comparison below is silently skipped.

> +		# perf reads at most BUILD_ID_SIZE bytes of the note, so a
> +		# longer id is printed in full by readelf and truncated in
> +		# the tables.
> +		if [ -n "${real_id}" ] && [[ "${real_id}" !=3D "${out_id}"* ]]; then

[Severity: Low]
Can this prefix match let a truncated build id slip through?  Since out_id
is only checked against ^[0-9a-f]+$, any short hex prefix of real_id
passes this check.

Because perf reads min(BUILD_ID_SIZE, descsz) bytes (up to 20 bytes, or
40 hex characters), comparing out_id for exact equality against
${real_id:0:40} would catch truncation regressions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209222838.8086=
-1-acme@kernel.org?part=3D6
