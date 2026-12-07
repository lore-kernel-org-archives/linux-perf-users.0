Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620582;
	b=2Jmc7R39m8pjyhqYeRz1yoXcx8Kklb8O4BN7cn4xbpAVwpRnz52Oi+zF1WkgE/LjT06l
	 0Y3xUMFfHXgo1isy1xVxFo9rhNRv7oqPpDIUj0np8fpJdOq2Tdpk4cB5jdJc8I8AbJKhF
	 GB3gAu5mM4GUq2Pdi62AkhydtXXEmfOidtBIrarIi1fvjSPnosDXoHEialqHrbbcjuRMq
	 iCXR1AIwskAtUCTlvBZkcP4bJPz2FRazKWJMlENWh7d5w69Pls8rRlkQlKLlUD2iX06Ix
	 IojL+XqNKHbeqx4aYooYZAyxUxIyUJKLVXhs2PIyVazvWxCe/DvP9soByY6JsvQgrDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620582;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+9LgTdI0Wc+eTzMO685QAUswrgpINr4oLGNeLkS0QJk=;
	b=uG0nrxGK+rNfCZWsW+BY/EZWf7XkHEnIep045FVC12KiFHoONEUB1gHnKir94f2B/mMJ
	 Ff4L8lhK5LOUykJb5MXnnU6NmXrYVEAhnvHdPa+Yo/HvjepFwKT/tRJqZJ3lvTAwI8pZC
	 AAibxpjrU8k7K7O+QMtLHdMtr09TLN4s7M+1tRPh/+hSBBiL64/HF1NUKCI8kzkyvx50Y
	 RYvPt/jQwA/ZRrlhsTUGsGHY64Jy7OX03/c3ykXMxATJbqEzMpWVCuOcYvHFEKe6Rc4vk
	 FRg6UbdHEvDSKIM1tgCdlsvlLqbih120kTxxM/skBK5Y2FB4HYILSCVik2Jj0u7qsgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSiBawZT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B71606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 05:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSiBawZT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 785CC1F00936;
	Mon,  7 Dec 2026 05:16:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620581;
	bh=+9LgTdI0Wc+eTzMO685QAUswrgpINr4oLGNeLkS0QJk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bSiBawZTALdlnQqAMpEjp7aZVCxnewY5NCqMnxYWwvT48Pcsb34UW8P2Wc3TbKJpU
	 4+OTvAo2JqEbAb2pEilami/2bUr8aMKLpe6z2464d7IrSFOA7LRikPxohBafBmrIDQ
	 P515bCmAEpJWyf+efVRLCuCbUflMJP0JakGlBSru1pU3MU0Wu7P5NYnqNYRLCZEgWh
	 3hflwAQcZgFk9ZN6WoBCi5J6NcDEhfI68sm4meVqWz51R+BH2rd5xs0xZc+IdfK16/
	 C3TigxpI3YOlzIhKfEtlng37tqmX2mjkrcDRqLqJeYqPOSya7Ox9NWhbYlctv37gZq
	 ekwpvhaOgzJKQ==
Message-ID: <sashiko-outbox-253333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 32/32] perf test: Add stat record metrics test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043316.1158103-33-irogers@google.com>
References: <20261207043316.1158103-1-irogers@google.com>
 <20261207043316.1158103-33-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:16:21 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf test: unconditional HEADER_PMU_FORMATS check fails
  without sysfs formats
- [Low] perf test: /tmp TOCTOU race reusing stat_data in
  test_stat_record_metrics()
--

commit d0623b6eaf584727d6b6b768f46ab987b9e259ed
Author: Ian Rogers <irogers@google.com>

perf test: Add stat record metrics test

This commit adds a shell test covering perf stat record, perf stat report,
and perf script metric output along with HEADER_PMU_FORMATS, and adds
cross-architecture recorded metric unit tests in tests/parse-metric.c.

> diff --git a/tools/perf/tests/shell/stat.sh b/tools/perf/tests/shell/stat=
.sh
> index 7cd9999fd526b..5a7ce3bc0cc5d 100755
> --- a/tools/perf/tests/shell/stat.sh
> +++ b/tools/perf/tests/shell/stat.sh

[ ... ]

> @@ -99,6 +115,142 @@ test_stat_record_script() {
>    echo "stat record and script test [Success]"
>  }
> =20
> +test_stat_record_metrics() {
> +  echo "stat record metrics test"
> +  if ! PERF_CONFIG=3D/dev/null perf stat -M insn_per_cycle true 2>&1 | \
> +    grep -E -q "[0-9]+.*[[:space:]]+insn_per_cycle"
> +  then
> +    echo "stat record metrics test [Skipped insn_per_cycle metric unsupp=
orted]"
> +    return
> +  fi
> +  stat_data=3D$(mktemp /tmp/perf-stat-test-data.XXXXX)
> +  if ! PERF_CONFIG=3D/dev/null perf stat record -o "${stat_data}" \
> +    -M insn_per_cycle true > /dev/null 2>&1
> +  then
> +    echo "stat record metrics test [Failed record]"
> +    stat_record_metrics_cleanup
> +    err=3D1
> +    return
> +  fi
> +  if ! PERF_CONFIG=3D/dev/null perf report -i "${stat_data}" --header-on=
ly -I 2>&1 | \
> +    grep -q "pmu formats:"
> +  then
> +    echo "stat record metrics test [Failed missing HEADER_PMU_FORMATS]"
> +    stat_record_metrics_cleanup
> +    err=3D1
> +    return
> +  fi

[Severity: Medium]
Will this check fail on hosts that support insn_per_cycle via legacy
hardware events but expose no sysfs PMU format files?

write_pmu_formats() only counts PMUs with sysfs format entries, since
perf_pmu__for_each_format() passes a NULL bitmap for built-in core terms.
On hosts without sysfs PMU formats (such as LoongArch), print_pmu_formats()
emits nothing, causing this grep to fail the test.

Gating this check on the presence of a sysfs PMU format directory would
avoid false failures.

[ ... ]

> +  if ! PERF_CONFIG=3D/dev/null perf stat record -o "${stat_data}" \
> +    -e instructions,cycles true > /dev/null 2>&1
> +  then
> +    echo "stat record metrics test [Failed record with events]"
> +    stat_record_metrics_cleanup
> +    err=3D1
> +    return
> +  fi

[Severity: Low]
Can reusing stat_data directly in /tmp across multiple perf stat record
invocations open a TOCTOU race?

Because stat_data is already non-empty here (and again for the default
record below), check_backup() deletes the unreserved ${stat_data}.old
path and renames stat_data away before open_file_write() recreates it
without O_EXCL or O_NOFOLLOW:

perf stat record                    local user
check_backup()
  rm_rf_perf_data(stat_data.old)
  rename(stat_data, stat_data.old)
                                    symlink(target, stat_data)
open_file_write()
  open(stat_data, O_CREAT|O_TRUNC)  <-- follows symlink

On multi-user hosts without fs.protected_symlinks or fs.protected_regular,
another local user can substitute perf.data or overwrite files as the user
running the test (often root), or cause test failures via stat_data.old.
Putting stat_data inside a private mktemp -d directory avoids the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043316.1158=
103-1-irogers@google.com?part=3D32
