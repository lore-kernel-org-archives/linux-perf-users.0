Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767652;
	b=Lbnaqsd+cYLb9wYS5zy24C/DyLINKoRPFNbtHNk5CZYWD2he2Gz+kb98nkkfkC7uBTv3
	 Z1TW9qJ8/gQws+DMkQ2o+xQGkeJd0aw4dMa7WrO9shCjbxk7sA0sU9SpuMFBsNRnWszkS
	 Z4GIOUs5XTpjHU7S4i0to5n8pagSwBCUTz1i8RPflwCmkaCl8LFnujaAUqk9LGU0IG6Dk
	 cNgt3kFu00HnK4dZGWYvp6jdQa6HfRyabIvPZY//QunaQy3YpVm4I7VSGsNij88vv3QnL
	 KuLP7TWW8zC+XYL7SjLWg+rVfV5TpqTAMrRUy6M9LpCsDF5Sb9RbBTAYRd/OI76a3rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767652;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x6vbsClkidZdDfAq2kTpfRCRYw0ujZOXPWLKpzBgaa4=;
	b=a10dApfIUS/i6nCGu+jq/ggM42P2zAuxyR41lhU25KDiCEoIDyJyr+CCbQckok9SKCEM
	 1GIxD1nJdLtEdVgWw+mG2rPSt2AthSYxpkjRVhs+NfgHlC5f7tVCcP5CPiR7isR+/N1eX
	 i0V7BOYHyWn248qCex9JugChB2vhtv/8zf9pNoApUbYmygVwr3Glhz7DWi6XylwXmVr+R
	 XyS8VSTZvzUrH4z+uLZqZ7V8Z9epl084TjWKUbwFJE/6TZPsa69lqlVQoUWkQoea34TTp
	 M2KPA6BDIy5YCGiu3OF7aNNb9c6AJ4Lx5JftxcvrcVjoz8pZLiORSa3cPGaj2BsBzwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jv0uGe5A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46049606A330
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 22:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jv0uGe5A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02C851F0092B;
	Tue,  8 Dec 2026 22:07:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767652;
	bh=x6vbsClkidZdDfAq2kTpfRCRYw0ujZOXPWLKpzBgaa4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jv0uGe5AlUil2i+nDrhZrogqaye29LoWS2YK4LNDVoY007rdJDRoEyNFPzD9/H9KE
	 avSAZTzlbxzRh0E0/ZeNzyM2ZcCcChLW8GgkWhI15kGc6MoxkF46klt1LfnvkBarks
	 3dYFOFVIDx32seID+hD6unwRBT2jD9zfmGBiIQTE3XT1cXCfZRox4mJz+cG+WqIFkg
	 8niFc9SUfcLyQmYYAc2djApTxRcwULtsVvChBIqEgyJHO9cuMYkApTyJYh5OFS+ihC
	 iGLwEEtOjF3Y+BKU8A1RlIMHHadhHduWdToostYZidWgK4yxExAm37pHgMLTYKTOAv
	 b7qxGd42oH4yQ==
Message-ID: <sashiko-outbox-257588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 10/16] perf pmu-events: Add e_machine to struct
 pmu_events_map
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208215047.2349040-11-irogers@google.com>
References: <20261208215047.2349040-1-irogers@google.com>
 <20261208215047.2349040-11-irogers@google.com>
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
Date: Tue, 08 Dec 2026 22:07:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf: map_for_cpu() matches EM_NONE tables when EM_HOST is
  EM_NONE
- [Low] perf: map_for_cpu() fallback loop does not skip EM_HOST tables
--

commit 975037ffc46b484e21d8b1c632671969806ab7f0
Author: Ian Rogers <irogers@google.com>

perf pmu-events: Add e_machine to struct pmu_events_map

This commit adds an e_machine field to struct pmu_events_map and restricts
map_for_cpu() to host-architecture tables first, falling back to non-common
tables when PERF_CPUID is set.

> diff --git a/tools/perf/pmu-events/empty-pmu-events.c b/tools/perf/pmu-ev=
ents/empty-pmu-events.c
> index 5a4f4dede1f90..1a1c56bb3d25a 100644
> --- a/tools/perf/pmu-events/empty-pmu-events.c
> +++ b/tools/perf/pmu-events/empty-pmu-events.c

[ ... ]

> @@ -5837,17 +5855,35 @@ static const struct pmu_events_map *map_for_cpu(s=
truct perf_cpu cpu)
>  				break;
>  			}
> =20
> -			if (!strcmp_cpuid_str(map->cpuid, cpuid))
> +			if (pmu_events_map__e_machine_matches(map, EM_HOST) &&
> +			    !strcmp_cpuid_str(map->cpuid, cpuid))
>  				break;
>  		}

[Severity: Low]
Can this loop match the common or testarch entries on hosts where EM_HOST
defaults to EM_NONE?

In tools/perf/util/include/dwarf-regs.h, EM_HOST falls back to EM_NONE on
architectures without an explicit branch (such as m68k or 31-bit s390), and
e_machine__same_arch(EM_NONE, EM_NONE) returns true.  With PERF_CPUID=3Dcom=
mon,
this loop matches the common table directly instead of excluding it.

Guarding this loop with EM_HOST !=3D EM_NONE (or map->e_machine !=3D EM_NON=
E)
here and in jevents.py avoids returning the common table while keeping
pmu_events_map__e_machine_matches() working for callers that match EM_NONE.

> +		if (!map && from_env) {
> +			i =3D 0;
> +			for (;;) {
> +				map =3D &pmu_events_map[i++];
> +
> +				if (!map->arch) {
> +					map =3D NULL;
> +					break;
> +				}
> +
> +				if (strcmp(map->arch, "common") !=3D 0 &&
> +				    !strcmp_cpuid_str(map->cpuid, cpuid))
> +					break;
> +			}
> +		}

[Severity: Low]
Should this fallback loop also skip entries where
pmu_events_map__e_machine_matches(map, EM_HOST) is true?

Every host-architecture entry was already checked and rejected in the first
loop.  On x86, setting PERF_CPUID to an incomplete string without stepping
(such as GenuineIntel-6-55) re-runs strcmp_cpuid_str() across all x86
entries, recompiling regexes and emitting duplicate Invalid CPUID messages.

Adding !pmu_events_map__e_machine_matches(map, EM_HOST) here and in
jevents.py avoids the redundant scan and duplicate diagnostics.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208215047.2349=
040-1-irogers@google.com?part=3D10
