Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856402;
	b=1JNlUpo2g94rIqRflwXuxtA7rpOunryeL9S3MdgvNiZCIt5nHody4XkVGcIB7gvG8iWb
	 41id81fH7KpS0vMhXL8viI4c/blB7pLhwzVECkYiB7fA3uJ6/i3pXGe2KHIO/UBmoF23e
	 8ixfrRElYR+3Z3myOLZFiy080yIXCpARp+rf/+22wxKq09UJlOhjFrnnYpFfvntT214vX
	 XOewkH1FDXfl7N0Zi50C8bCaRrYrLgTnbsuNjfzZpZPveVjoioj9aldXiUYOZDrzqx7Yl
	 4ni0GluuNpO9Du/BGB8Kk4kXWAKuCkowfy9FHW4THGt50L7IWxsKeenyryITrBpjXrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856402;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kfB+DyqLFJltVj4RSjuHWEwPxmrkqrNuEFa4EOYIr3A=;
	b=UdLu/xuVBS3CRePSZHv4+H2CmPXWL/W522T9m4a0xiP6xRYnIzbSwtv8CmCIN9UugMaC
	 Ntya3sAsHeDQvzkReWCKpZngpIupdNzj0MTBoqZ7mYE4ZyATPMoVsPehHYzD5X3sDCSjv
	 6oAPIAA9QCtTtkt28P0FQd6jlljffAaZjfZQF90LpzQttSyeBuSkqrVciWM/a8oTehmz0
	 akUuX/+vJYzSGQn60Rxc+3nhi6hcVumJ9bhh4sv2Ae4Rq2vdKDIUuR8qRQP49IKllgilV
	 tbXCOYQj8UZMm4cxM9/OzmA3LVP2HshOD2P74iCaZOWQ4/7lxfUzRffqGpiHrFfxpFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+mXt3kf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DA6606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 22:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+mXt3kf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB40F1F0092B;
	Wed,  9 Dec 2026 22:46:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856401;
	bh=kfB+DyqLFJltVj4RSjuHWEwPxmrkqrNuEFa4EOYIr3A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S+mXt3kfwVXYDvDiocqPBOa28oxGtBx4SaETwZUY60/sCKSAwyGXJAve5F0IAbZWx
	 dUQSu+qm7PFYoAFg3iIZeQhYitBY4ZQXZJxkkQ7JbW/J/GlJ13o15pchqC/UoFUZqn
	 7fMD3/VqBRN6Q/nyB9mIJBlTTBZ+BptOW7TeFe37xUG3421T8THh/DqsLUKn2X/AOk
	 I+KNOr+/UFxW19HEi8aUvc9epUn1Yckq268ZW7nRqBdWIDtjhHN+cck9B4Do7OwXxO
	 Itbc9mnkugaECeMyAsFs9V1LCPcsQ377jtoKjS6f67Qrm2A4bdKW3nnmtjKC09x5dj
	 peXJhiJ6+13Lw==
Message-ID: <sashiko-outbox-259819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/8] perf tests data: Check perf list options
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261209222838.8086-9-acme@kernel.org>
References: <20261209222838.8086-1-acme@kernel.org>
 <20261209222838.8086-9-acme@kernel.org>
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
Date: Wed, 09 Dec 2026 22:46:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf tests: race with dynamic events in test_list_options()
- [Low] perf tests: test_list_options() added to data_pipeline.sh
  instead of list.sh
--

commit ebf4a328699996692fd17361d27cd8437ec053d7
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf tests data: Check perf list options

This commit adds test_list_options() to data_pipeline.sh to check the
--unit, --details, and --deprecated options of perf list.

> diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/s=
hell/data_pipeline.sh
> index bc179a97b1ac2..1c0e4bd1e95e6 100755
> --- a/tools/perf/tests/shell/data_pipeline.sh
> +++ b/tools/perf/tests/shell/data_pipeline.sh
> @@ -371,6 +371,76 @@ test_inject_known_build_ids() {
>  	echo "Override injected build ids from a list [Success]"
>  }
> =20
> +test_list_options() {
> +	echo "Check perf list options"

[Severity: Low]
Should test_list_options() live in tools/perf/tests/shell/list.sh instead
of data_pipeline.sh?

It only invokes perf list and does not use perf.data, noploop, or mlock.
Putting it here keeps it out of "perf test list", which matches suite
descriptions by substring and selects list.sh's "perf list tests".

It also subjects these checks to data_pipeline.sh's mlock requirement and
top-level skip gates for wrapper-script perf binaries and "perf test -w
noploop".  Moving test_list_options() into list.sh (with setup_python.sh
scoped to the JSON subtest) avoids both issues.

[ ... ]

> +	if ! perf list --no-desc > "${plain}" 2>/dev/null || [ ! -s "${plain}" =
]; then
> +		echo "[Skip] list: perf list produced no events"
> +		return
> +	fi

[ ... ]

> +	perf list --no-desc --deprecated > "${deprecated}" 2>/dev/null ||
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
Can this comm -23 check fail spuriously when dynamic events disappear
between the two unfiltered perf list runs?

perf test runs non-exclusive shell tests in parallel by default
(sequential is false in tools/perf/tests/builtin-test.c), and
data_pipeline.sh does not declare the (exclusive) requisite.

Unfiltered perf list --no-desc enumerates live tracefs events via
tp_pmu__for_each_event() and live DRM clients via
perf_pmus__read_drm_pmus(), while --unit software and --details run
between the two snapshots:

data_pipeline.sh                        probe_vfs_getname.sh
                                        perf probe ... (adds tracefs event)
perf list --no-desc > plain.txt
  tp_pmu__for_each_event()
  (captures dynamic probe)
perf list --unit software ...
perf list --details ...
                                        perf probe -d ... (removes event)
perf list --no-desc --deprecated
  > deprecated.txt
  (probe is gone)
comm -23 plain.sorted deprecated.sorted <-- spurious test failure

A transient DRM client or concurrent drm_pmu.sh run can trigger the same
failure.  Restricting the --deprecated comparison to static PMU categories
or marking the test (exclusive) would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209222838.8086=
-1-acme@kernel.org?part=3D8
