Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694014;
	b=y3g//DEqftj/cosVceAVbJ0ioBT8hcoP26TViAqoQk2ZidkVRKXFq5yHFo6fcXX5FULS
	 xAT+TNtV+QVB4oE0wLUjB1EqJU7acxTW5UegYIH5EKwHeWDcteKsdChUi7LJ9tmOzRRk9
	 I2LjVkanrrIGFd1Y/+uOZwCv9k7QclMaITqhxlL9wLRqIIr6iV4TANLiSUf5OEEbdvcjq
	 C+7r77FZmsYinPyhBEL3BxEb1ZU8gpireLeH8qdRdRuEDKx7J6ZTgcCeWeY8XKHwCqNsE
	 h8ESpnXeZ1FQ7H01cLDkiRjaUDtoiL0fez1HI4ZGbD5onxySmEQ3owpdTKW1zEwrtVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694014;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0xGqStJWtcq4p0lcAwL8JUQrrBw7Ol5W1QFeoxbYgUw=;
	b=CdUhu6ojIf6GZ+xFzq94Oripg+DtblZZDieYmTBS+jUXfpimiRTG01r9GEGkM3P+Dtls
	 8NUk3BDx9nv3De9DiIy+6qzZ/BNPnVNPODhycj/0l9j6TMEfpqIPH3rRcUQRqEv6S/VJG
	 afouGhpYU0XCi+TIuONsGEtV0K6iLt0zcHPIqomHXnrFL6WsyUa0rUI/IRrC3NrmqrvDX
	 pCcQ3aYJ1PN/qcBlse+HAJzscZlANk1mSKf7+YzP/noAb3bO88lHBFRPfj+Q9N2H/KIBE
	 f0mHBlflgQVPbFkzH+cDB/mi9so8D4u7uSd5mbu8leESr7cwzOi/Dg33QhY8yMvyJiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWF2jmkG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B10606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 01:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWF2jmkG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BD1F1F0092B;
	Tue,  8 Dec 2026 01:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694014;
	bh=0xGqStJWtcq4p0lcAwL8JUQrrBw7Ol5W1QFeoxbYgUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eWF2jmkGI6Wao31lr9oq+iJqsw7Vi7N8H6uWcVWX8wlXPfiPyKM5gDENF9vr7eKKA
	 ZVTnAOrM6pQMQVif9mN4AT1/dVRV6hAc7puKzsbKYtIxYBRUaI1zdH2HkhAPhQNftd
	 80xV51b1O7OakVHtM9uW8C7ysr1dvjE403XeZALW1OCLn5Z8NuD0+fotzrAHXxxnjk
	 /NVE0wQuDXGSq0U8p1pA3A0YTcsEamY5TBUpV8CT6DmCEce/L1RZk14Rur1TWYF8th
	 qRPBc1j01uzjPxBhiDI43ILSZc+sGW5W8RQKeCyze7obRND95wyJx8829iMrvMHXWV
	 b4wdgkXB8p7tw==
Message-ID: <sashiko-outbox-255535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/8] perf tests data: Archive a userspace workload
 recording
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208011743.17148-2-acme@kernel.org>
References: <20261208011743.17148-1-acme@kernel.org>
 <20261208011743.17148-2-acme@kernel.org>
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
Date: Tue, 08 Dec 2026 01:40:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf tests: workdir leaked if mkdir fails or signal arrives
  before trap
- [Low] perf tests: fragile perf_bin resolution and awk matching in
  data_pipeline.sh
--

commit 55688ac02be165dd00a650681bf11bfc4f4f00b4
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf tests data: Archive a userspace workload recording

This commit adds a shell test that records a userspace noploop workload
with an isolated build-id cache, runs perf archive, and verifies that the
resulting tarball includes the workload's build-id entry.

> diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/s=
hell/data_pipeline.sh
> new file mode 100755
> index 0000000000000..beaa2fe8eedde
> --- /dev/null
> +++ b/tools/perf/tests/shell/data_pipeline.sh
> @@ -0,0 +1,89 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# perf data pipeline tests
> +
> +err=3D0
> +workdir=3D$(mktemp -d /tmp/__perf_test.data_pipeline.XXXXXX) || exit 2
> +
> +# Keep the build-id cache changes made by the tests out of the user's
> +# ~/.debug and ~/.perfconfig.
> +export HOME=3D"${workdir}/home"
> +mkdir -p "${HOME}" || exit 2
> +
> +cleanup() {
> +	rm -rf "${workdir}"
> +	trap - EXIT TERM INT
> +}
> +
> +trap_cleanup() {
> +	echo "Unexpected signal in ${FUNCNAME[1]}"
> +	cleanup
> +	exit 1
> +}
> +trap trap_cleanup EXIT TERM INT

[Severity: Low]
Can this leak workdir if mkdir fails or a signal arrives before the trap is
installed?

If mkdir -p "${HOME}" fails, the script exits without removing workdir, and
a signal before trap leaves it behind.  Installing the trap right after
mktemp -d and calling cleanup before exit 2 closes both windows while
preserving the skip exit code.

[ ... ]

> +perf_bin=3D$(readlink -f "$(command -v perf)") || {
> +	echo "[Skip] perf not found"
> +	cleanup
> +	exit 2
> +}

[ ... ]

> +	id=3D$(perf --buildid-dir "${cache}" buildid-list -i "${data}" |
> +	     awk -v p=3D"${perf_bin}" '$2 =3D=3D p { print $1 }')
> +	if [ -z "${id}" ]; then
> +		fail "archive: no build id for ${perf_bin} in ${data}"
> +		return
> +	fi
> +
> +	perf --buildid-dir "${cache}" buildid-cache -a "${perf_bin}" ||
> +		{ fail "archive: cannot add ${perf_bin} to the cache"; return; }

[Severity: Low]
Will perf_bin fail to match buildid-list output when perf is a shell wrapper
script?

On distributions where /usr/bin/perf wraps a versioned binary (such as
Debian's /usr/bin/perf_<ver>), readlink -f resolves perf_bin to the wrapper
script, while buildid-list prints the executed binary's path.  That leaves
id empty and fails test_archive, and buildid-cache -a cannot add the script.

Separately, if the perf binary path contains whitespace, default awk field
splitting truncates $2 at the first space, causing $2 =3D=3D p to miss it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208011743.1714=
8-1-acme@kernel.org?part=3D1
