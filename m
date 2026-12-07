Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635065;
	b=wCW+7x2Ylbl8+Fah77GybKWVYBrlkrfZ275/tCMXoMGzWWiTyV7kOCmSZbw3G4WweJsu
	 mAa1B03RFtfZ9UWGLpIzE7J6odpf+PzR8MliQjdkmTIr7mCU+aUHxiEcRsCMT/yPoY3RH
	 knAJNsXeWdtjyKHm2EYm8shRhB10xEKPMQ2YU3+vjk4QDYBpB2dtkj17ze1PgcOrFLZdq
	 VNu8nsmIuUk1qhmSVXjq2JZqdRPvgj3i8DaBtE2Hitj0mqzSkXMXN/82VkiNDlFFpnglw
	 Jat/x4gOI0durxGAYxUTDcLq/8DYp8lhGJi2X3h40ORYbk2EnpLjKdDIphE6VsOO90A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635065;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=peSZcDNvoh/NUiVvS1Md1Kird1FoRGVHo2D2PI4HshE=;
	b=ALOqH4veoAYJ2jEI3Yquc3MPo4tg9GdZetpRBswe0Thh6i9KuAmvhfIGvfwsNIo5Ev6j
	 ZHbb/bnz5bt5E18SRAcZrlxuSQSole3ESb3lMtLBqPy7mF9JTljBcH9UNsH3lnU7i1tZu
	 r+2oqQjmzwGQ3W0a6AwoUdTs3lCaMUMIYc3BNLNpi+qaOrnyvPP4p1TF/tOdmPYSr0iT/
	 A5O1mIUz6ligWC/W3a3+qn7MZzjBu5spDGDydp2noEkpD3oyZZ16DsC1Ea3iBBHLFA2qx
	 bTgIMxtZaOqerd7jf9czzQQ+9RSt++so3brZbQ9qVre/pvCcIciXMU2X7VfxVell8ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VN5JvV2o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2551606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 09:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VN5JvV2o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91FEE1F00936;
	Mon,  7 Dec 2026 09:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635064;
	bh=peSZcDNvoh/NUiVvS1Md1Kird1FoRGVHo2D2PI4HshE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VN5JvV2o4xtpmppoN8UCWH8jhjmiIZSXp9z+Lke8wXWsjXgC8Lst6MODyLpmFL/BA
	 lEqezhsFL87a1sJndAq/0CzVq2hym7PgNzjbzAxfnDvYrK28mRnfYB23ZQjHPf576K
	 DEvJTZEUtgOGVRxE9PY34oK/1f+PBwWRCduhNa+TnvF5GGe+RUtuBqZiAYKvQIV7/K
	 hatzmLOmQSb+CwTO26ZZ/eBIHDnphqy2Rif/jpFWTXXRCK2fy7F1ThXjEE4KwthrYQ
	 N8MuABIB49fKXfdgsMWbP08HrKnqg/otP57Cj2KuKWizXwJIXUUgun6olch6yKgOwa
	 BC+i5Atbqfvjw==
Message-ID: <sashiko-outbox-253674@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 16/16] perf test: Add perf sysinfo shell test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043534.1163844-17-irogers@google.com>
References: <20261207043534.1163844-1-irogers@google.com>
 <20261207043534.1163844-17-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:17:44 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf test: test_sysinfo_filter() omits glob wildcard and
  exclusion checks
--

commit 239ed91b3410cd4ebae93e9975c0e9a33f702470
Author: Ian Rogers <irogers@google.com>

perf test: Add perf sysinfo shell test

This commit adds a shell test for perf sysinfo covering default summary
output, --pmus, JSON validation, PMU glob filtering, and -i perf.data
inspection.

> diff --git a/tools/perf/tests/shell/sysinfo.sh b/tools/perf/tests/shell/s=
ysinfo.sh
> new file mode 100755
> index 0000000000000..c8619b2463f23
> --- /dev/null
> +++ b/tools/perf/tests/shell/sysinfo.sh
> @@ -0,0 +1,88 @@

[ ... ]

> +test_sysinfo_filter() {
> +  echo "Filtered perf sysinfo output test"
> +  perf sysinfo -o "${sysinfo_output}" software
> +  grep -q "^software (" "${sysinfo_output}"

[Severity: Low]
Should test_sysinfo_filter() use a glob pattern (such as soft*) and verify
that "^Summary:" and non-matching PMUs are omitted?

Passing the literal name "software" does not exercise wildcard matching in
pmu_one_matches_filter().  Checking only for "^software (" also lets the
test pass if filtering or summary omission in cmd_sysinfo() breaks and
prints all PMUs and the summary.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043534.1163=
844-1-irogers@google.com?part=3D16
