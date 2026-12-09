Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856128;
	b=meuhzWjPtLw6a23z9NVxQv/+G4VmUApyzXAtJ7vINmKH7dOHjvbfDpGQkAXbstxx9gr6
	 ZnSrGp9AFO5X+/a1FysE2xC48W1dKNgyYwM0t5qHyvqC6Z8WMujj7aYeYNnojDPAFgDzD
	 7Zo+OgGBPGi7I4f2IeEDSHEYYE/HQSkd/lhMKCwGovjbAUmrKortAy02coL9/HRbEmwdG
	 NVeFeJyQIS34iXvCEgpAaFjq//MjmGtlf/NNmpleXpd+ehQMycSyjIg2sjifVDMixcP4h
	 KCyaMDPfg0nbpVNCCcsonK5ovKKk8TX9AyUXD3zf0L94DbPe1DBMRS/MY8GizgyejGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856128;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RU5PkC1888JQpgs1VK6JEnPofxCOeU+3SkxRiVn7Qes=;
	b=cHadOEq6+/7BSPxTgvkpYTpmOI+Ns/w1fzUB+hVekrgJGOmES1Kdfk5zq8Yh7puh//85
	 U0E4o3PPJVfJYntE7JugPqqQc17XyyP5zjQE+njmkBBYs3YL2cz17YWuwJX3bFDSoxpd1
	 ZO3rCAdLIcV4btpU9ZBPDiIl9qC6aBRwm69NHxmXZU7A+mjXI/dl9sg4pesw7SwxevNsW
	 aWMt6WGcrVNOOo5GlcylYUYSNtMBn1wuJV77o+glOd2W0wv/LZ35uJT5KXH4Ic+TGHlD8
	 yTzYtWpdKP/tC6anCvxQN/MIR2XqPOoUDFXtKgSmi/XA3365eGXe2D3waxTgLNvuO8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyi+7qKv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2148606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 22:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyi+7qKv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 369541F0092B;
	Wed,  9 Dec 2026 22:42:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856128;
	bh=RU5PkC1888JQpgs1VK6JEnPofxCOeU+3SkxRiVn7Qes=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eyi+7qKvrDiAovQnwXSMOISU4uDPDMysi8zwQMSALj4l6QnhZGnjv18COmojucY9g
	 TQUyy1IC+piX1rzn/afg4G1yuvGJH1/i8VJsRwu2QqMOEfXFDFK//hO2opyZGy1t/l
	 T6WzJUBGj4NGYNK1qE+vPgjrESXjBKgoN68WehEVBeN04cAq6baDT8K+jXahOyl3Wk
	 5krk1AAJM+UySkRd23fNTUIMylTMkULZ4ieIjYVHhxhzGX5LzeBsnKmm4k3kEFPIvz
	 dXPzR/njtYh2c13uP17KBefYj9gUXB67vOrxQpnm8ubXmWtStXuQm3F9SDNe4cs7y8
	 yPCMtBimjoCDg==
Message-ID: <sashiko-outbox-259815@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/8] perf tests data: Verify buildid-list with-hits
 filtering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261209222838.8086-5-acme@kernel.org>
References: <20261209222838.8086-1-acme@kernel.org>
 <20261209222838.8086-5-acme@kernel.org>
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
Date: Wed, 09 Dec 2026 22:42:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf tests: test_buildid_list_hits() misparses DSO names with
  spaces
--

commit ceef8574d56a50288356d8232148e4bff9cf2c9d
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf tests data: Verify buildid-list with-hits filtering

This commit adds test_buildid_list_hits() to data_pipeline.sh to verify
that perf buildid-list --with-hits keeps sampled DSOs, drops unhit
mapped DSOs, and preserves their build IDs.

> diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/s=
hell/data_pipeline.sh
> index 2b6ddcb76d1c5..550670eaaf772 100755
> --- a/tools/perf/tests/shell/data_pipeline.sh
> +++ b/tools/perf/tests/shell/data_pipeline.sh
> @@ -29,6 +29,10 @@ fail() {
>  	err=3D1
>  }
> =20
> +has_path() {
> +	awk -v p=3D"$2" '$2 =3D=3D p { found =3D 1 } END { exit !found }' "$1"
> +}
> +
>  perf_bin=3D$(readlink -f "$(command -v perf)") || {

[ ... ]

> +	# -H prints DSOs that were sampled but have no build id with the id
> +	# column empty, i.e. a one field row; the injected table omits
> +	# them, so the NF =3D=3D 2 rows below are the ones with build ids.
> +	# comm -13 keeps the full-list paths that the --with-hits list does
> +	# not have: mapped DSOs without samples.
> +	awk '{ print $2 }' "${full}" | sort > "${full_paths}"
> +	awk 'NF =3D=3D 2 { print $2 }' "${hits}" | sort > "${hits_paths}"

[ ... ]

> +	# The build ids in the --with-hits listing must be the ones from
> +	# the full listing.
> +	awk '{ print $1, $2 }' "${full}" | sort > "${dir}/full.ids"
> +	awk 'NF =3D=3D 2 { print $1, $2 }' "${hits}" | sort > "${dir}/hits.ids"

[Severity: Low]
Can whitespace-delimited awk parsing in has_path() and
test_buildid_list_hits() misparse DSO names that contain spaces?

dsos__fprintf_buildid_cb() formats buildid-list output with "%-40s %s\n",
so a sampled DSO without a build ID starts with 41 spaces.  If its name
contains a space (such as a " (deleted)" suffix), awk strips the leading
spaces, sees NF =3D=3D 2, and causes the comm -23 check to fail spuriously.

Similarly, if perf_bin or another mapped DSO lives under a path with
spaces, NF is at least 3, so has_path() fails to match perf_bin, $2
truncates paths in full_paths and full.ids, and NF =3D=3D 2 drops the entry
from hits_paths and hits.ids.

Checking for a non-space first column (such as !/^ /, as perf-archive.sh
does) and extracting the path after the build-id column avoids both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209222838.8086=
-1-acme@kernel.org?part=3D4
