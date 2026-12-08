Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694785;
	b=oBCST9A8C7bokyb6UBYVrE7QIxus6MEkk7/Wy4h6X57eVPgL65U1B+x1sknCU848eH9a
	 uaw4FMUxssVDd/X4vAMGCPHGdqTSNo5iqsJicYHaOM0rg/j6V9J4QfeH2InocFhKmwF16
	 k5gfOkpPxKsPGiLxIXZ3p1467kjkT0Jj3PpAtbytBCM6Nk+fXwgbNN0DbZ2/tSKG6Gy3y
	 +CyVl3mNx5lD7FkBmmEDZ1SB4sQKmwqpLH2IB08hvALYgYUnPZpidtGhAhMRyomo7Ulah
	 hr9m7QeGSO174DgX52oj/ze8ukm3Y6loTi/HWvHSOo8UXKl/kU4PqjCEJ8zDUthM4vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694785;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KJNZFNu8ofTQJsUL2uzt1fsVXTiBV1pwD/ubDPV6xaU=;
	b=eHsuFChWhNq69X9H+gK+WUC+FpudmZzu0LYpgP7B5sdSbnCia66nRUhSJdjTDGaXckjW
	 85w8cxVmrvA0361fG0xvPSjNbThSF1wAyXWTwXHuRGOMrMcN8dVQYAEjIzmqwdqbGDdzF
	 f8lekBhwDH3wECnhV3t+KqOqmz4WCKeufrq/u4bCpXoXFMeTOR7F5R1K2XtQozPFXtMrv
	 ZZ9hZwBmHNMlgDJJYnF3L0TM58q6uvMO6AXWZtqr30+fkb25QaLSSGryXOejWJSbDp+GI
	 bGVz/giQjwy0t+UHkOYTk0U1WCoRuEBsunxzghXa8BUt2PsG+R8JagH8oPjO0UwPL8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ttjj0pr9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50034606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 01:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ttjj0pr9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D63DC1F00936;
	Tue,  8 Dec 2026 01:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694784;
	bh=KJNZFNu8ofTQJsUL2uzt1fsVXTiBV1pwD/ubDPV6xaU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ttjj0pr95WIA3BQo5ulCbjybVxFKiEnmm22RO/+k/MEnVjkj+iO34DaYmkdgYUAye
	 9prFe+4igY5ewXs0aZXAvWLUd6qdoEstm6VjFyqt4Kd4kibDL+RjEq6Q77DLDVM9qk
	 xBo+331rzKJcCqWyuM4LmyS65mlg1A4JVD6eX3L8Veg4xTmIP5AJKJXBkF7CpAgG6/
	 GSTSn3pcrtRXRUm65cY3MEzfISQPvrdZBu/VWxD4JxVfNJWuAq3ujfNXpQaD9IsTHd
	 ZZ5gQlE3D6zXoQyvjNDAGg+G3GE9QDxAjLZt2SW+jSZ7+OIEq8Xr3eAB+lHDNtVNb/
	 Smk0SWez7NY3Q==
Message-ID: <sashiko-outbox-255572@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 8/8] perf tests data: Check perf list options
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208011743.17148-9-acme@kernel.org>
References: <20261208011743.17148-1-acme@kernel.org>
 <20261208011743.17148-9-acme@kernel.org>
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
Date: Tue, 08 Dec 2026 01:53:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf tests: test_list_options() compares live hwmon
  descriptions across runs
--

commit e8b25e6bdd6f100b6baba1d66f20cba312591098
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf tests data: Check perf list options

This commit adds test_list_options() to data_pipeline.sh to verify the
--unit, --details, and --deprecated options of perf list.

> diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/s=
hell/data_pipeline.sh
> index c4a8ae3e3356c..cc893673af973 100755
> --- a/tools/perf/tests/shell/data_pipeline.sh
> +++ b/tools/perf/tests/shell/data_pipeline.sh
> @@ -336,6 +336,73 @@ test_inject_known_build_ids() {
>  	echo "Override injected build ids from a list [Success]"
>  }
> =20
> +test_list_options() {

[ ... ]

> +	if ! perf list > "${plain}" 2>/dev/null || [ ! -s "${plain}" ]; then
> +		echo "[Skip] list: perf list produced no events"
> +		return
> +	fi

[ ... ]

> +	# --deprecated adds the events hidden from the default listing.
> +	perf list --deprecated > "${deprecated}" 2>/dev/null ||
> +		{ fail "list: perf list --deprecated failed"; return; }
> +
> +	sed '/^$/d' "${plain}" | sort > "${dir}/plain.sorted"
> +	sed '/^$/d' "${deprecated}" | sort > "${dir}/deprecated.sorted"
> +
> +	if comm -23 "${dir}/plain.sorted" "${dir}/deprecated.sorted" | grep -q =
.; then
> +		fail "list: --deprecated lost events from the default listing"
> +		return
> +	fi

[Severity: Medium]
Can this comm -23 comparison fail spuriously when hwmon event descriptions
change between the two perf list runs?

cmd_list() enables descriptions by default, and
hwmon_pmu__describe_items() formats live sysfs values like power1_average
into them.  If a reading changes during the intervening --unit and
--details runs, comm -23 sees a mismatch and fails the test.

Passing --no-desc to both perf list invocations, or comparing only event
name lines, would avoid volatile descriptions while still checking that
--deprecated is a superset of the default listing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208011743.1714=
8-1-acme@kernel.org?part=3D8
