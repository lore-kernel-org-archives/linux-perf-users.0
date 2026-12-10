Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921078;
	b=zkszwDdDCf8pwVJ82+GHRF52SIL8SFDFHGZaApsgHtPwZpnjisVPUM3G/HN1FTVv/0xh
	 /awEFk04ztBzdOwI+vY9JkXZ4Rh0aPtT4GJ5d/LPRycNHoq3z4EcsDjhQDc5UxOT9KCqk
	 tlpvR7r6w7P52Qly3jkXN58BiQ1GPtafU/tQYirG/NHOrA38ja3kzXbLTJc8AG5CsjbK2
	 72dduKl6cptl/z9h44DIVfU9DkAKErduJkGGfgHnFWUseWrI9pkhgCmHwfqT2noUUJk1h
	 f+IHN5vSuQmyJn41MSUtrGiaGJPADvrtQzQhDl9LftTwrXGYiCjRgkNaivus5dczckQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921078;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bccXwEj/AYsvXdlccSoc2m9BHOUZaL0ckFVfmzXaGUU=;
	b=FAm8dTIPVMKLVBB6KaNM9SYBMYZ+kvMUO65dT05RAxTLTynnQ6ns7s7m2B1bw3yMktWm
	 Khu9dRnkHKUqj0ECeZxfZKwIq1UzT23WhdTkFdCIb5Mc8ctbsdA0rdyVxjLaN9Pifnr9H
	 Hu1nEEvRULQ+ObkozaVEx6jmAkujZWnioXs0YH7x1g1e6Xc1Im5PtnftQvLuAyJ8SoWkj
	 3OBZVr7K3HORS9lUutFUB86Ex6ouL/r03FU5Eei+1BNZIxCx07EN89baNBQBLu0E9WKss
	 WOaClwv7H3bUGDCCOsz7LAbwBiUJ435ilnFE9jlgaxvsLenVNttqtm8OLFqkj5dKEMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hY2qjZ83;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0B3606A331
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hY2qjZ83
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B82B11F00A04;
	Thu, 10 Dec 2026 16:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921077;
	bh=bccXwEj/AYsvXdlccSoc2m9BHOUZaL0ckFVfmzXaGUU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hY2qjZ83/2Mr70VqLXxjDrcRzqI2nD9U/kudBQiYSCzQKlc9itTqkgLs1DYei5LZR
	 2gJfA4/+/JTk/3Q7Ggb+R07Puav82DF4zWvZnTdMavWQPl8j4ifqUIx8A5EbyDGWBf
	 E/mRWKYfCDbXRTwWg4sWy43QkzDGjaeChs0EP2oNQB+W5fG6Cxin2V1fiVl9bMBTme
	 2TVKIALfRd+g5+q9s13wyQR5nZvBiAyBEu2x3b67PEoEwIK87gz1G2KVSDpQGrYMBI
	 wmwUPYIDBNBpyXgMEBFOCYNZWBKWu/t2K8BYai7D7rzrGGVB1QbqPOfPED5j0ST534
	 wpZUup0si2FeA==
Message-ID: <sashiko-outbox-261654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/35] perf cs-etm: Disassemble from the same kcore
 that Perf decoded with
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-4-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-4-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:44:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: get_dso_file_path() trusts any readable /kcore path ahead
  of build-id
--

commit 7a8dec5347ce4bd4d276be5aca2d96e16aeb5416
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Disassemble from the same kcore that Perf decoded with

This commit updates get_dso_file_path() in arm-cs-trace-disasm.py to return=
 a
readable /kcore path directly when disassembling a --kcore recording, and
drops the explicit -k flag from the CoreSight disassembly shell test and
usage documentation.

> diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python=
/arm-cs-trace-disasm.py
> index cb1c7d3200956..fee2ca6e22c44 100755
> --- a/tools/perf/python/arm-cs-trace-disasm.py
> +++ b/tools/perf/python/arm-cs-trace-disasm.py

[ ... ]

> @@ -105,6 +106,9 @@ def get_dso_file_path(dso_name: str, dso_build_id: st=
r, vmlinux: Optional[str])
>              or dso_name.endswith("/vmlinux") or dso_name.endswith("/kcor=
e")):
>          if vmlinux:
>              return vmlinux
> +        # Perf already loaded the recorded kcore, use the same file
> +        if dso_name.endswith("/kcore") and os.access(dso_name, os.R_OK):
> +            return dso_name
>          if dso_build_id and dso_build_id !=3D "[unknown]" and len(dso_bu=
ild_id) > 2:
>              bid_candidate =3D os.path.join(
>                  buildid_dir, ".build-id", dso_build_id[:2], dso_build_id=
[2:], "elf"

[Severity: Low]
Can this shortcut bypass the build-id cache for a userspace binary whose pa=
th
ends in /kcore?

TraceDisasm.process_event() passes sample.dso_long_name as dso_name and
discards sample.dso, so get_dso_file_path() cannot tell a kernel kcore map
apart from a userspace executable at a .../kcore path.

Because this check runs before the build-id cache lookup and only tests
os.access(dso_name, os.R_OK), a modified file or named pipe at that path is
passed straight to objdump instead of the cached binary, disassembling the
wrong file or hanging subprocess.check_output().

Checking that sample.dso is a kernel map (such as starting with [kernel) and
verifying os.path.isfile(dso_name) before returning dso_name would limit th=
is
shortcut to recorded kcore files.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D4
